Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434760;
	b=F7njXmJReVVCRjD6mW112EasYa5LDzvkTlB3aPrxkGPXTDzqvxFIial0JFUy4f/WzKO+
	 s35SYrppPxHGCUoIFL+fFbpVmSjPsEhFG8KFnYtiV/0UTHjA3CqO1HeFY7lhWyfmBWIVz
	 Bj6g3v5KvWEJzezfQ967NcKDSWOSKuDfo5zyIeXrAsPMiQiiRvMvzSKTzVqdTPrCxNDj4
	 JJzsLpB2BdhGLSDKtn4ind2cU9sc5UF3OwJfk62QtaaUCgeu3BYuXqbj4XwXJ1y6DWGp6
	 NfTPXTtnYhgUDNj0v5D3zFU3Yh57FCzCD2cSlJI1TApajJyETJywHTT182Xu79btxpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434760;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KyvR2neJ8vxtmsGS1MWN6sdUSP2T97VK6Qpi2dYzQ0g=;
	b=S/rWOkWs38C3EATTmjOPjlfR11Qu+l73IFwg/od4iRzZlFN+YJONHRes/Tv1ZFemdiYv
	 UstV1sUB1UgLuVv0bDyGRYkMMLPvrwzQLyuq0ztjOMhJi9+OT0YiBt/AsuowybykJOniD
	 FLBZUDtuZvhtT/lKw0G0Wg61OcaRQeHqsFLzLGg8OG2cXSVXl+K5dilzKOBe7KT7Aqybn
	 8NQF0nN4FTQ9tM+Tzov6E7RcJ7QsaK9LMnLtLCyNsESr92BEzPZUDIyBDAu8ET2hLdqjL
	 vgZKeJCBW8+paDwZ5RAN0Wbj1P3PYr8mzYkqcmHeAdiD5I5Cpc0hLk0XYasgXof4hCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DV6Dpu+H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7586B606A322;
	Wed, 16 Dec 2026 15:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DV6Dpu+H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8CCE1F01567;
	Wed, 16 Dec 2026 15:25:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434760;
	bh=KyvR2neJ8vxtmsGS1MWN6sdUSP2T97VK6Qpi2dYzQ0g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DV6Dpu+Hs3FoLflaiOm82Uf9UsCfkFjFSz7w6uEPR27Z/U34g/oaPagHw/83+vTi/
	 RYq4/V9+stf3LG3j2/Z7OJOiG16XbXrB7IKMJmsKPrQKUGEHjXlpl6JgB6MBWMQWzi
	 9v4RTY8s0RjaoO21VgNnNiJg+HAIhGVB7QC/nxTE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Ryhl <aliceryhl@google.com>
Subject: [PATCH 7.3 0460/1124] rust_binder: read u64 pointer in BC_FREE_BUFFER
Date: Wed, 16 Dec 2026 15:43:21 +0100
Message-ID: <20261216145353.981391619@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1109,7 +1109,8 @@ impl Process {
         Ok(NewAllocation(res))
     }
 
-    pub(crate) fn buffer_get(self: &Arc<Self>, ptr: usize) -> Option<Allocation> {
+    pub(crate) fn buffer_get(self: &Arc<Self>, ptr: u64) -> Option<Allocation> {
+        let ptr = usize::try_from(ptr).ok()?;
         let mut inner = self.inner.lock();
         let mapping = inner.mapping.as_mut()?;
         let offset = ptr.checked_sub(mapping.address)?;


