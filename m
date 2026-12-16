Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439604;
	b=OaISIcUUE08paLhPF+oJ9bXrCl2NZ3VFw41ql0xXZdQbPvRR8D8nz1kQTlam1ntNK4Cw
	 Q2vhFFv5WuT3Xf/igKppzqiTGv6Hb8DTHtV6CjIxBvYJZthFFmKG3LizToO9JCXXIrTRF
	 /boJ7I0uZcEfPBojZLvsxKCOb92I9RgDJujZkC8RbzWL3mUTzTMGi4bF68waH7xmxJpQM
	 Okl78BdgHEweJA+JttLYhCuEDgdv8+LX+frxTofIoKUXeX5ThjSeaxMNmYXU6vvXyVTWr
	 8rdCSd8hvkNFVrRGFS0yYlNdCNCeDUfzjsVrBQT0ehbBqdVAZD8nTnpXDpEw2QVnxpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439604;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qHqJReeS+2SND7xxB9oDwfIeareiDoVXWNRa6wvHBHw=;
	b=46XYUjnTkprfbi7mIsD+4XeDa0F7mdmpzT3myGLhyGlkuuchNdFC6JSq0bG6x3/3Nwkp
	 h73Asnb3wYrob+bg1hU32gKxqO5KYyXBw5q+8DIbrA+LBrXez1pvBN5JFcjTU5Hse274f
	 3/TZArXuRqpU+qfoMeDcYeGPhQtrtICGU9zxddyxPjSi1JhFbY6iQCkucCIR8yjiZn9Cg
	 m2+uh6SjcAkzwmexkofDmKlg+oOtiUqMWHb3x+VY5kT2YIwvAkd6Km3tAdN44WfedW5h+
	 OllOuQVewJDTjKtCbf51+GLVEqxSK5WffhN8nJNJeOHijenHHhqX5xExVjNMxhRQ99g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZAUfHwiP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6821606A31D;
	Wed, 16 Dec 2026 16:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZAUfHwiP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF7381F01562;
	Wed, 16 Dec 2026 16:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439604;
	bh=qHqJReeS+2SND7xxB9oDwfIeareiDoVXWNRa6wvHBHw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZAUfHwiPeE96nH/LXYMo0Sd0umd6hGHiwdWrgUiDwZoSchGiROqTFdMr+k7/5w2Ej
	 RG5++yDVuAn3QgHwFAVri4U1PW72Vc9wgolLxWJ4m1ifDHK/bz18wKPlJLT0+mhq0L
	 B9t0jH0B9FsM+zBiTupwgNL/gjVtVL1A+JE67Nqg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Ryhl <aliceryhl@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 719/986] rust_binder: clamp write_read buffer sizes to usize::MAX
Date: Wed, 16 Dec 2026 15:49:38 +0100
Message-ID: <20261216145346.147047342@linuxfoundation.org>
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
[aliceryhl: resolve minor conflict in thread.rs due to `as _` vs `as usize`]
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/android/binder/thread.rs | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index f69c1b412213a..b3d5f6a7d12f3 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -1389,9 +1389,10 @@ fn oneway_transaction_inner(self: &Arc<Self>, info: &mut TransactionInfo) -> Bin
 
     fn write(self: &Arc<Self>, req: &mut BinderWriteRead) -> Result {
         let write_start = req.write_buffer.wrapping_add(req.write_consumed);
-        let write_len = req.write_size.saturating_sub(req.write_consumed);
+        let write_len = usize::try_from(req.write_size.saturating_sub(req.write_consumed))
+            .unwrap_or(usize::MAX);
         let mut reader =
-            UserSlice::new(UserPtr::from_addr(write_start as _), write_len as _).reader();
+            UserSlice::new(UserPtr::from_addr(write_start as usize), write_len).reader();
 
         while reader.len() >= size_of::<u32>() && self.inner.lock().return_work.is_unused() {
             let before = reader.len();
@@ -1459,9 +1460,10 @@ fn write(self: &Arc<Self>, req: &mut BinderWriteRead) -> Result {
 
     fn read(self: &Arc<Self>, req: &mut BinderWriteRead, wait: bool) -> Result {
         let read_start = req.read_buffer.wrapping_add(req.read_consumed);
-        let read_len = req.read_size.saturating_sub(req.read_consumed);
+        let read_len =
+            usize::try_from(req.read_size.saturating_sub(req.read_consumed)).unwrap_or(usize::MAX);
         let mut writer = BinderReturnWriter::new(
-            UserSlice::new(UserPtr::from_addr(read_start as _), read_len as _).writer(),
+            UserSlice::new(UserPtr::from_addr(read_start as usize), read_len).writer(),
             self,
         );
         let (in_pool, use_proc_queue) = {
@@ -1514,13 +1516,15 @@ fn read(self: &Arc<Self>, req: &mut BinderWriteRead, wait: bool) -> Result {
             }
         }
 
-        req.read_consumed += read_len - writer.len() as u64;
+        req.read_consumed += (read_len - writer.len()) as u64;
 
         // Write BR_SPAWN_LOOPER if the process needs more threads for its pool.
         if has_noop_placeholder && in_pool && self.process.needs_thread() {
-            let mut writer =
-                UserSlice::new(UserPtr::from_addr(req.read_buffer as _), req.read_size as _)
-                    .writer();
+            let mut writer = UserSlice::new(
+                UserPtr::from_addr(req.read_buffer as usize),
+                usize::try_from(req.read_size).unwrap_or(usize::MAX),
+            )
+            .writer();
             writer.write(&BR_SPAWN_LOOPER)?;
         }
         Ok(())
-- 
2.53.0



