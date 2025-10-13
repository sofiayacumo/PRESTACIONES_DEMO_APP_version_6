import { useEffect, useRef } from 'react';
import { Html5QrcodeScanner, Html5QrcodeScanType } from 'html5-qrcode';

interface QrScannerProps {
    onResult: (result: string) => void;
    onError: (error: string) => void;
}

const QrScanner: React.FC<QrScannerProps> = ({ onResult, onError }) => {
    const scannerRef = useRef<Html5QrcodeScanner | null>(null);

    useEffect(() => {
        const scanner = new Html5QrcodeScanner(
            'qr-reader',
            {
                fps: 10,
                qrbox: 300,
                rememberLastUsedCamera: true,
                supportedScanTypes: [Html5QrcodeScanType.SCAN_TYPE_CAMERA]
            },
            false
        );

        scanner.render(onResult, (error) => {
            // console.warn(error);
            // onError(error);
        });

        scannerRef.current = scanner;

        return () => {
            scanner.clear().catch(error => {
                console.error("Failed to clear html5-qrcode-scanner.", error);
            });
        };
    }, []);

    return <div id="qr-reader" />;
};

export default QrScanner;