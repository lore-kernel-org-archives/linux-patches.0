Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438599;
	b=SXAtLQdbYNkps7rQPa0S6bt0QKW7TsrJx0IxEXBvAYJ1BXi/vtm5x2hBuwo9j5yUFHuO
	 ct4h3AXkGEeKxjENUIKpJZNlBe18oXes611tGFRlSPCPHnfjdT4M6SXrpjvXtLCq62Bt+
	 QyWqMsbp7UHbG6vZ0sCDKS9c6uFiJnj6WBtP5QZQh48Evh0ILWKkafZZlJOpTV17KXKKL
	 ksmxNmaCzNQCM6N/zw7nv0OmPSE5bY/XddtJXyVNV24bz9zRmxsYeOALhEDTJdO5NZ2XM
	 jvTe9y9DcRuDrF7MVd6Eyo8LQLZKRD2kygrHIzRsg7HmEjfL82wVxFdFUOeH+CAqt7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438599;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qBKswxD6GVY90mFjDjmooREAn+W4xFHDuDPMbbiAFhw=;
	b=ZNnT2wNyw9FNj2dxcCWCZPEt40GnvUuuMk5rrSPgahrezIFYKSFfdKYI3xYQouFDjemy
	 yOm0t1MHJavXK7y1x/F1R41tguuiN8GUheQYGviciESL9nNzbpDwhhbR7YQAxZ2U1rCdb
	 8okgSueT1nR8T++5nl6SSSTmjnXtjlMHddvc7vL1hfRYz/MlLAyHrbzN+E3ORXpOjRQp6
	 jcfDQAi/Af1+Lw/L8fBSActonqj87kWDM/A98XoVTH8ib2bYEtRN8Bb6ES6NRJLs9NLUU
	 wBfHNoJnijwL84ZGJkHUneDcYVg3nH5II01MmDneXL090eBcEOlBbJj3rrniXFKWWlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nM2j4oSR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A64AF606A321;
	Wed, 16 Dec 2026 16:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nM2j4oSR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F215B1F01568;
	Wed, 16 Dec 2026 16:29:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438599;
	bh=qBKswxD6GVY90mFjDjmooREAn+W4xFHDuDPMbbiAFhw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nM2j4oSRznzySr/x7mObY/fOR2cHdBpAPYKY8YZmpLuTkOMu7K2wa1A7C4Kt9Aolp
	 0owBuQZZf0b9MozhL5goVkrYTuw0cLtSmE9fFbTAaQem0ut8LcRmrXH982nStnZuGx
	 0ed3WS+qq507XVOAxcJMasLieLDFXHTjGO+o7vb4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Ryhl <aliceryhl@google.com>
Subject: [PATCH 6.18 401/986] rust_binder: read u64 pointer in BC_FREE_BUFFER
Date: Wed, 16 Dec 2026 15:44:20 +0100
Message-ID: <20261216145338.782843832@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Alice Ryhl <aliceryhl@google.com>

commit b8c17faca445929c3c5218ffc371c11ef89faf3e upstream.

On 32-bit kernels, BC_FREE_BUFFER reads a usize instead of a 64-bit
binder_uintptr_t from userspace. This desynchronizes the command stream
and misinterprets the remaining bytes, causing subsequent commands to
fail or leaking the buffer. Thus, read a u64 pointer on all platforms.

To match legacy C Binder behavior, out of range pointer values are
ignored, rather than reported as an error.

Cc: stable@vger.kernel.org
Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
Link: https://patch.msgid.link/20261126-binder-32bit-fixes-v1-1-22fc21baf6f8@google.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/android/binder/process.rs |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1039,7 +1039,8 @@ impl Process {
         Ok(NewAllocation(res))
     }
 
-    pub(crate) fn buffer_get(self: &Arc<Self>, ptr: usize) -> Option<Allocation> {
+    pub(crate) fn buffer_get(self: &Arc<Self>, ptr: u64) -> Option<Allocation> {
+        let ptr = usize::try_from(ptr).ok()?;
         let mut inner = self.inner.lock();
         let mapping = inner.mapping.as_mut()?;
         let offset = ptr.checked_sub(mapping.address)?;


