/* SPDX-License-Identifier: Apache-2.0 */
/* Stubs for the OpenSSL 1.0 API used by the Marvell GPS HAL (SUPL over TLS); secure assistance is not supported, plain positioning is unaffected. */
int androidGetTid(void) {
    register long r7 __asm__("r7") = 224; /* gettid */
    register long r0 __asm__("r0");
    __asm__ volatile("svc 0" : "=r"(r0) : "r"(r7) : "memory");
    return (int)r0;
}
long SSL_CIPHER_get_name(void) { return 0; }
long SSL_CTX_free(void) { return 0; }
long SSL_CTX_load_verify_locations(void) { return 0; }
long SSL_CTX_new(void) { return 0; }
long SSL_CTX_set_cipher_list(void) { return 0; }
long SSL_CTX_set_verify(void) { return 0; }
long SSL_connect(void) { return 0; }
long SSL_free(void) { return 0; }
long SSL_get_current_cipher(void) { return 0; }
long SSL_get_error(void) { return 0; }
long SSL_get_ex_data(void) { return 0; }
long SSL_get_ex_data_X509_STORE_CTX_idx(void) { return 0; }
long SSL_get_fd(void) { return 0; }
long SSL_get_peer_certificate(void) { return 0; }
long SSL_get_shutdown(void) { return 0; }
long SSL_get_verify_result(void) { return 0; }
long SSL_get_version(void) { return 0; }
long SSL_library_init(void) { return 0; }
long SSL_load_error_strings(void) { return 0; }
long SSL_new(void) { return 0; }
long SSL_read(void) { return 0; }
long SSL_set_ex_data(void) { return 0; }
long SSL_set_fd(void) { return 0; }
long SSL_shutdown(void) { return 0; }
long SSL_write(void) { return 0; }
long SSLv23_client_method(void) { return 0; }
long SSLv3_client_method(void) { return 0; }
long TLSv1_client_method(void) { return 0; }
