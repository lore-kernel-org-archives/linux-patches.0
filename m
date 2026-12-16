Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439613;
	b=b5/cYy2knH1yDtX0gAN7bnL6zMlyrlUkD22no7Pp3bOGiiRGssIZKbkUji98og+2+G51
	 rKOajlhKLenoVWlx/woJhH39Ca5uEmA4VmFsd9nXQnRGq/OafQ+5kneocohjZQHd8loux
	 wxqufu8Psydk3vmTYkv/u/q09VyfjKD/EcHRMkfrf5zeXlA5/Hs+fpHWCUT8Gf1VID4yr
	 SeIS1Na1O/So11pbdfA7j8io7AcwmFJFsHwlIlqIubm+k7HGWK6jppBSVTBnNHhf/fLLE
	 tkeAyP5xN+8W0z7awjW9+KwUcXoR55uUWfDYbeOsH3OYzl2koERT3I88VuGhadlkuyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439613;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NFzvk/fuKQkmnuGfnQQk7EtX+Pv5meFNDo86aLu79eU=;
	b=k3TkmFVe5g5JhWerbEVZS3AmKmJW2yK7e26auB05bK/k0Z++d8PMZLVWuSCaU3bYcMWW
	 cRt30U6T3iaqDl2IDSScTWFry1BMwFZueOGCsHYwFCBnyolcZpoFkXwzGik/9vAvz69wk
	 qh1Q2i/Q7E2X34HlAVRaa1iYJw0cUIx31vBSMqt8jUPzzimNqzntL5NAhmImNeqMbTAuv
	 Y1EIEv7qo7f3rJJeQ/GbXhUeCTLWTOH7ONlG0vxZ6xicMV1KTCgfRxfbctrzIMOQceNyl
	 c7If3HEaHRKxEWhisnwHjJXH6wsVYDxGFGmtZBYc/jAYIJ3g3NQyJpiDFdo+gtlyzyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fh6FZUeQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 268D4606A320;
	Wed, 16 Dec 2026 16:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fh6FZUeQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2769F1F01562;
	Wed, 16 Dec 2026 16:46:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439612;
	bh=NFzvk/fuKQkmnuGfnQQk7EtX+Pv5meFNDo86aLu79eU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fh6FZUeQ7JgRhxlMz+Oa+bYLgPKY3Dh2VdCXdihBA/CoiqCPeyt9qx/PFqqny5RY0
	 CFr71MuIJsGBOAXHYorVKGG1FQLxzA/tv7tukfpe9nDiPhf/hGZ50Tv/ng1RIc0geI
	 FU+l1zMy7aazR5row/jDB9/R3fM16eZaMrEeXNhI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Ryhl <aliceryhl@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 721/986] rust_binder: align scatter-gather buffers to u64
Date: Wed, 16 Dec 2026 15:49:40 +0100
Message-ID: <20261216145346.194213761@linuxfoundation.org>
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

commit b426d7e0314b379b45669e169ac52aa9a2fbc142 upstream.

Currently, claim_next() aligns scatter-gather buffer lengths using
ptr_align(), which is 4 bytes on 32-bit systems. However, when userspace
computes the buffers_size, it assumes the kernel will always use 8-byte
alignment. Thus, to align with userspace and C Binder on 32-bit
platforms, update this code to use 64-bit alignment always.

Cc: stable@vger.kernel.org
Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
Link: https://patch.msgid.link/20261126-binder-32bit-fixes-v1-4-22fc21baf6f8@google.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[aliceryhl: resolve minor import conflict in thread.rs and use core::mem::size_of in rust_binder_main.rs]
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/android/binder/rust_binder_main.rs | 5 +++++
 drivers/android/binder/thread.rs           | 4 ++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/android/binder/rust_binder_main.rs b/drivers/android/binder/rust_binder_main.rs
index 2b04e83835f6c..91f1bde8a0341 100644
--- a/drivers/android/binder/rust_binder_main.rs
+++ b/drivers/android/binder/rust_binder_main.rs
@@ -276,6 +276,11 @@ fn ptr_align(value: usize) -> Option<usize> {
     Some(value.checked_add(size)? & !size)
 }
 
+fn u64_align(value: usize) -> Option<usize> {
+    let size = core::mem::size_of::<u64>() - 1;
+    Some(value.checked_add(size)? & !size)
+}
+
 // SAFETY: We call register in `init`.
 static BINDER_SHRINKER: Shrinker = unsafe { Shrinker::new() };
 
diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index b3d5f6a7d12f3..0a46576f74187 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -31,7 +31,7 @@
     ptr_align,
     stats::GLOBAL_STATS,
     transaction::{Transaction, TransactionInfo},
-    BinderReturnWriter, DArc, DLArc, DTRWrap, DeliverCode, DeliverToRead,
+    u64_align, BinderReturnWriter, DArc, DLArc, DTRWrap, DeliverCode, DeliverToRead,
 };
 
 use core::{
@@ -215,7 +215,7 @@ impl UnusedBufferSpace {
     /// into the buffer is returned.
     fn claim_next(&mut self, size: usize) -> Result<usize> {
         // We require every chunk to be aligned.
-        let size = ptr_align(size).ok_or(EINVAL)?;
+        let size = u64_align(size).ok_or(EINVAL)?;
         let new_offset = self.offset.checked_add(size).ok_or(EINVAL)?;
 
         if new_offset <= self.limit {
-- 
2.53.0



