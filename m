Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381147;
	b=SdjrAM7huzw1Uabsjv6gQW/o483kvC+t1v4PDThDHohDJgyg3fNIlU4WmENI4RY8cHZ5
	 xk1slaeZxA5db5IfyuUK1/4pTWMBxv3sRF7pLhRE3XD3buoH8F+rBmpeEMKGYic3OVgzJ
	 FXuFbAgYYJEjzBuCAVR4WIlVOf0bY4+OHYi+rTZD9/EKdBucyARHEzFX3T53CAEx8pLRY
	 bdGN5k2ta/b+R3aVl6QSPYGNAVNu2vcEkB5rvjR7QgdeXnso9ZaH3r+idijWWCrqcetUu
	 Nfgh9JqoUXMGuM47CxigTxZmGZ5m3uLpzaDhttHvYEmwHPzn7rkOSxcX41JiGORtGQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381147;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D0TgkzUE9izGpJKbFkcd2h4C8fxrDnYvCaoGNwJtXDs=;
	b=k/Ker6KOENuiDfTCXps8HgtVoaBbwrzJX/lCGUa9UO6OzTcwg+2Saq7vBSemxXYo6qKr
	 IdbT9RnOBpyXIUNr0Nu/WKu1FkXTS0Pdqv+FCrs9pHaLU1ehHZiBQok0kBCW/TqkfZYMf
	 c3tKl7YS9HzaIckCvQDAkCs8RHImTRudB6WSR6i6tzdTK1O1qkFJzNS3pQRzIcWXF+UVF
	 /+uNnxN/Wbd+ZWO6OnzWNSd9HSdCRZKL0+QzKL/3sz97racJ+7OHBCl4ogX1GTmbHeM0j
	 XIG/33D5rreyjnKhy64Atf52RunApI3dA689F9OAiSbRSzCbe5ruKgmSY6vvB8AimtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A5DwXj60;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1A3606A32C;
	Fri,  4 Dec 2026 10:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A5DwXj60
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 144521F000CE;
	Fri,  4 Dec 2026 10:45:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381147;
	bh=D0TgkzUE9izGpJKbFkcd2h4C8fxrDnYvCaoGNwJtXDs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A5DwXj608SCYG5UgF1PfY3irkQiTIErVeFwZLe243KiPcGVzeU8cUGtdl5YGiq0Jm
	 fqgWsriS+V1PE6ooR6niWl13D22E6YveTJY+krh2q0Mt5/fHoAWepNbZYN5vsC6Ela
	 FgnLTfWCpSSMfB56WW1uQKIZz4FOC/ExefFd2anA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	spidermana <xuyiwen14@gmail.com>,
	Marwan Mohamed Zein <marawanzein222@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>
Subject: [PATCH 7.3 580/742] rust: iov: fix return lifetime of `copy_from_iter_raw()`
Date: Fri,  4 Dec 2026 19:07:24 +0900
Message-ID: <20261204100650.542269545@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Marwan Mohamed Zein <marawanzein222@gmail.com>

commit df71affdd95ea60fa3fb31e666389a53fd3297db upstream.

The returned slice is derived from `out`, but lifetime elision
ties it to `self` because this is a method. Explicitly bind the
return lifetime to `out` so the returned slice cannot outlive
its backing buffer.

Fixes: 06cb58b310ea ("rust: iov: add iov_iter abstractions for ITER_SOURCE")
Cc: stable@vger.kernel.org
Reported-by: spidermana <xuyiwen14@gmail.com>
Closes: https://github.com/Rust-for-Linux/linux/issues/1265
Signed-off-by: Marwan Mohamed Zein <marawanzein222@gmail.com>
Link: https://patch.msgid.link/20261114132156.49243-1-marawanzein222@gmail.com
[ Reworded title. - Miguel ]
Signed-off-by: Miguel Ojeda <ojeda@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 rust/kernel/iov.rs |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/rust/kernel/iov.rs
+++ b/rust/kernel/iov.rs
@@ -161,7 +161,7 @@ impl<'data> IovIterSource<'data> {
     ///
     /// This will never write uninitialized bytes to the provided buffer.
     #[inline]
-    pub fn copy_from_iter_raw(&mut self, out: &mut [MaybeUninit<u8>]) -> &mut [u8] {
+    pub fn copy_from_iter_raw<'a>(&mut self, out: &'a mut [MaybeUninit<u8>]) -> &'a mut [u8] {
         let capacity = out.len();
         let out = out.as_mut_ptr().cast::<u8>();
 


