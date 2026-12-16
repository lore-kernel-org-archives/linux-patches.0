Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434769;
	b=JbZuIlr52N4+P61462nQifBCUN0v3ywKyd7BEYK1j++VDLp5HWmVpJYRNZ6608flHfcE
	 cU0rZpLxZas8nHS8w0MmvVtbaSZP0N7gki6cQfzFHaq1KEHVrWM4uIiURczEyj3IStJgk
	 Cd+nQqqW7kk90EGetSVto6bOit005G8J4PEcB1r7Jv3T/8P/fSC8qXMzLTWSExUMm7LYC
	 s5IFxQVR+ytcU1ejRxYFCXhxeQ05eCEKhvnT9iyTKS+tjp4G2SUjKnRN15ddyHiK/AYVT
	 6LYo1ZWq0Sa6G4qUUbWl6hXh+jABqP8JgbfMXgTcpPwVheKlvxd9pRKMylpCEkTKmqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434769;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ie3H+1+Qc14cRSamYbwofhNJIRYQ2RO9GjkTgl2iicY=;
	b=kEW5cMvS31c2XtPWfv2EGQKxUfG1dCzd9CLdKBd1ZkWuDA9ttZ9HZiMjRck6N+fiSIc0
	 cU+OHrBoKb0PSWyoPovw4m1FeLnqzYLjQuT7R3lVs4V1GzFFzQf/LdpqCWOLTWs838MzC
	 VM42bBPSBVcyT6v7QuktvfNhfYDXOVqx0tY+brsJM67M779V3v8Pd0nAn32996HvP2knK
	 4o2oZsBgEd9YNqT2IBVPXD9xda4SOBIJKqqQagRXHRuvFBL1I0dC+jpT5c1hPzR7C/Eow
	 SeI/sGJS0UYHuO0ovB1A0udXBeU97g39tVP8AS4dBYL+oWMsmTnTUOPAv2KZzMgGOtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xp7z64Ss;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9CB606A31D;
	Wed, 16 Dec 2026 15:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xp7z64Ss
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C7261F01562;
	Wed, 16 Dec 2026 15:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434768;
	bh=Ie3H+1+Qc14cRSamYbwofhNJIRYQ2RO9GjkTgl2iicY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xp7z64Ss8uEXkKC6GNmBOzp9uVQvDNeZTviIG2mxIpvMcMfBeS+DFRuaU0LE5Z/4I
	 7iGx1u/c3sAtFmKHRuLYWAioIcLW1xRpmj0W/x6eotFI2gd17zCIZcH12adZo+W4e+
	 rHQUDNmJAWN59vN10w4Oo/xw8EwvXJTy2ktu+sRA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Ryhl <aliceryhl@google.com>
Subject: [PATCH 7.3 0463/1124] rust_binder: align scatter-gather buffers to u64
Date: Wed, 16 Dec 2026 15:43:24 +0100
Message-ID: <20261216145354.059448990@linuxfoundation.org>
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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/android/binder/rust_binder_main.rs |    5 +++++
 drivers/android/binder/thread.rs           |    4 ++--
 2 files changed, 7 insertions(+), 2 deletions(-)

--- a/drivers/android/binder/rust_binder_main.rs
+++ b/drivers/android/binder/rust_binder_main.rs
@@ -293,6 +293,11 @@ fn ptr_align(value: usize) -> Option<usi
     Some(value.checked_add(size)? & !size)
 }
 
+fn u64_align(value: usize) -> Option<usize> {
+    let size = size_of::<u64>() - 1;
+    Some(value.checked_add(size)? & !size)
+}
+
 // SAFETY: We call register in `init`.
 static BINDER_SHRINKER: Shrinker = unsafe { Shrinker::new() };
 
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -31,7 +31,7 @@ use crate::{
     ptr_align,
     stats::GLOBAL_STATS,
     transaction::{Transaction, TransactionFlag, TransactionFlags, TransactionInfo},
-    BinderReturnWriter, DArc, DLArc, DTRWrap, DeliverCode, DeliverToRead,
+    u64_align, BinderReturnWriter, DArc, DLArc, DTRWrap, DeliverCode, DeliverToRead,
 };
 
 use core::mem::size_of;
@@ -212,7 +212,7 @@ impl UnusedBufferSpace {
     /// into the buffer is returned.
     fn claim_next(&mut self, size: usize) -> Result<usize> {
         // We require every chunk to be aligned.
-        let size = ptr_align(size).ok_or(EINVAL)?;
+        let size = u64_align(size).ok_or(EINVAL)?;
         let new_offset = self.offset.checked_add(size).ok_or(EINVAL)?;
 
         if new_offset <= self.limit {


