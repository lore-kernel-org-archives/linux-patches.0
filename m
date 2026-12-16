Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434763;
	b=MtDuv+yrOWGMloh82Y252j0qvZKQdDz0ImIZ48RrP3kV/8l/gAjuNiYqqzxpekBsTM0C
	 mkKoPE4oWQ7e3DaShvOBalAtha6/RaZmMjTAR9T8uTA1SxJlEUA3gQ/MavhtdRJcEsuOg
	 fk/ubnr/cv2bTJrUVf9nkSTtUAogvcohFN22w5EIStCvNoT+Xqd7+nJ+n2i/L9QEjFwT6
	 za6EhCb8kYWLDD0f0fzbyrYjFKtcVPcGgd6GtSh+JUXt/dUJFkBVdBILLCbp6WOrlk6my
	 aWpUnv8FnGyJP4/pdJWXlO6MPSOPl3PJf/A9n6LBTF1QtmYSQmkd29ifrTiDbii4B5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434763;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3INdl8vRzix9/HwiRco6d6Z4oBZvSZZLVllAi9TtndM=;
	b=XW2B1BKwnM0Rxfh+7VkvM0QnH2qYgOIOoopgF4yLKNAhI3JHNszYar9K/HPdEW2e2wdA
	 HjbzP8Oo5RmExYSXK/v8R3uSGg4ogMiVj/xPsL63MosDh2f8U3ZDPg9wXOkVM96U3xaXX
	 UdVnTcq5c6BiZ0SNTyTJFDjSduRa+vcZk1bdoYgUEOlLVRzxWCiBUdEH6htkrz3IZv7E2
	 6j+97R8VAU9iAad3a8JkNfw9H9zF6u3YccY9CnlHOr++2and5NIkH/8TMHhtr9GJogTM0
	 18jREmduy/aMvcoEAnkC6MUKS1fxwAIupX2ReephGL9g111b47TrMFoR2KPjrWylF2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="gOtU3/7V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0B6606A31D;
	Wed, 16 Dec 2026 15:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gOtU3/7V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 921271F00936;
	Wed, 16 Dec 2026 15:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434763;
	bh=3INdl8vRzix9/HwiRco6d6Z4oBZvSZZLVllAi9TtndM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gOtU3/7VuqVMDE8PHkpA/Bj9xuTjHvmgHNK/+dVekuiwvBiXjo16KGygrIAvVRKU0
	 yX+FGmSwOlgHUcKvFF/zERmJq/j40po0S4edIUFhLA5mjby2s5BqF8bUGbijGf/ewn
	 c9a9i3Sf7Y8K9nuQilkyAUVCBR2LvDWsMA+DB3VI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Ryhl <aliceryhl@google.com>
Subject: [PATCH 7.3 0461/1124] rust_binder: clamp write_read buffer sizes to usize::MAX
Date: Wed, 16 Dec 2026 15:43:22 +0100
Message-ID: <20261216145354.009629164@linuxfoundation.org>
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

commit fdb387a46ff62d49b7039071cc3749e1eaa62281 upstream.

On 32-bit kernels, casting `BinderWriteRead` buffer sizes to `usize`
silently truncates lengths of 4 GiB or more modulo 2^32. Moreover,
`Thread::read()` subtracts the remaining writer length from the
untruncated 64-bit length, inflating `read_consumed` by multiples of
4 GiB. Thus, clamp these buffer lengths to `usize::MAX` and compute
`read_consumed` from the clamped length.

Cc: stable@vger.kernel.org
Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
Link: https://patch.msgid.link/20261126-binder-32bit-fixes-v1-2-22fc21baf6f8@google.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/android/binder/thread.rs |   14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -1481,9 +1481,10 @@ impl Thread {
 
     fn write(self: &Arc<Self>, req: &mut BinderWriteRead) -> Result {
         let write_start = req.write_buffer.wrapping_add(req.write_consumed);
-        let write_len = req.write_size.saturating_sub(req.write_consumed);
+        let write_len = usize::try_from(req.write_size.saturating_sub(req.write_consumed))
+            .unwrap_or(usize::MAX);
         let mut reader =
-            UserSlice::new(UserPtr::from_addr(write_start as usize), write_len as usize).reader();
+            UserSlice::new(UserPtr::from_addr(write_start as usize), write_len).reader();
 
         while reader.len() >= size_of::<u32>() && self.inner.lock().return_work.is_unused() {
             let before = reader.len();
@@ -1552,9 +1553,10 @@ impl Thread {
 
     fn read(self: &Arc<Self>, req: &mut BinderWriteRead, wait: bool) -> Result {
         let read_start = req.read_buffer.wrapping_add(req.read_consumed);
-        let read_len = req.read_size.saturating_sub(req.read_consumed);
+        let read_len =
+            usize::try_from(req.read_size.saturating_sub(req.read_consumed)).unwrap_or(usize::MAX);
         let mut writer = BinderReturnWriter::new(
-            UserSlice::new(UserPtr::from_addr(read_start as usize), read_len as usize).writer(),
+            UserSlice::new(UserPtr::from_addr(read_start as usize), read_len).writer(),
             self,
         );
         let (in_pool, has_transaction, thread_todo, use_proc_queue) = {
@@ -1614,13 +1616,13 @@ impl Thread {
             }
         }
 
-        req.read_consumed += read_len - writer.len() as u64;
+        req.read_consumed += (read_len - writer.len()) as u64;
 
         // Write BR_SPAWN_LOOPER if the process needs more threads for its pool.
         if has_noop_placeholder && in_pool && self.process.needs_thread() {
             let mut writer = UserSlice::new(
                 UserPtr::from_addr(req.read_buffer as usize),
-                req.read_size as usize,
+                usize::try_from(req.read_size).unwrap_or(usize::MAX),
             )
             .writer();
             writer.write(&BR_SPAWN_LOOPER)?;


