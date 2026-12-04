Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379307;
	b=hWzfxO97qor9bAvl5oKHkakPN2dPQ4vOcugHSppnytmH8E+fjdQadsyIdz8jG3MMiren
	 3MPApU9uG5EQSYxwIcpDajeJGmIpl6Kbp4006JtVXiEQQH8LiKVo+t4uDcZUmInE4RfpU
	 GisZ79iwzgP9UXolEGHh9o6S193Ns8ZHHpjXNAOUPda7ifBaV8TA3N8ZlnW9QJOD+cu3h
	 OZi1J94Zavzu5M0TrYag0kLw4C94e6cSQzaXX+U1bYwDF5oB/o0S11qtIeBbyEzQiDdUO
	 +fHwmORBVD8E0HGP01HvJaOXaNF2ZSxvvCQXUP+mhJxWbajezAyNqkUkm68DQIjASGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fJ5MLvY0yfa/woguRrW3KDFKpgb5M/++7wHD1VGgqdM=;
	b=VPsAmly1VA839JDZt8HHn/nMF9plwh/qC8Tu8eklgm0LBKOG1DBYm+JPIUsW4WKUZJsv
	 bDBKTBg/4KGvndv8tygH7e/IMnu6NbX/FwYBF24KITLzDv3Xy2ESGp2GniF6STCZga0We
	 oj70o+h0UFDJ77HU3Atsa8w1hZn4rAOHnrNHg/G13bkoYxhLodQHHrEs6vDbfegLtq0rP
	 mrch/A8U3nfFDPUmyGNDIuZ9T5gNPP6P4VolbFmjq+GaJjUAjkB8aLalpM/vV/u2KrLci
	 VWw7eYowIqQH95zlywJT2j7+k++jC5+FuNkgjT4vc8ORsTve4bpJsZigL711Eb5XpNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GCFAKTk4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B328D606A32C;
	Fri,  4 Dec 2026 10:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GCFAKTk4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBCE01F000C2;
	Fri,  4 Dec 2026 10:15:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379307;
	bh=fJ5MLvY0yfa/woguRrW3KDFKpgb5M/++7wHD1VGgqdM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GCFAKTk47qLAuphGBEfOh2uGolO/8S16/5DNZbgrxbMc1ohtR4Ny7NBsLUU07/xfm
	 HCFaX2Ixt/7qUQS3b3RvGjHT/kDKfSuFYPidw55TdbwvpIl0woOVwU0THbY7WnhZzh
	 QWOlrb0suJrqmKjUwwSVaNz2pCcMLOGMJGKPVqr0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wahid Khan <wahidzk0091@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 010/742] ksmbd: refuse to read a handle that is not open for reading
Date: Fri,  4 Dec 2026 18:57:54 +0900
Message-ID: <20261204100635.316270106@linuxfoundation.org>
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

From: Wahid Khan <wahidzk0091@gmail.com>

[ Upstream commit 2fd145f8865bb1a6c38a3dc68fa44290008789d8 ]

smb2_create_open_flags() picks the open mode from the read and write
bits of the desired access. FILE_EXECUTE and FILE_READ_ATTRIBUTES select
neither, so a request for FILE_WRITE_DATA | FILE_EXECUTE |
FILE_READ_ATTRIBUTES opens the file O_WRONLY.

smb2_read() accepts FILE_READ_ATTRIBUTES and ksmbd_vfs_read() accepts
FILE_EXECUTE, so a later READ on that handle passes both checks and
reaches __kernel_read() on a file that has no FMODE_READ:

  WARNING: fs/read_write.c:518 at __kernel_read
   __kernel_read
   ksmbd_vfs_read
   smb2_read
   handle_ksmbd_work

Any client that can open a file with write access on a share, including
a guest session, can trigger it; with panic_on_warn it takes the machine
down.

Return STATUS_ACCESS_DENIED when the file is not readable.

Fixes: f44158485826 ("cifsd: add file operations")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
Reviewed-by: Ian Bridges <icb@fastmail.org>
Tested-by: Ian Bridges <icb@fastmail.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
[ sashal: adjusted context: the new FMODE_READ check is inserted before this tree's if (!work->tcon->posix_extensions) { line instead of upstream's if (!fp->is_posix_ctxt) {. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/server/vfs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index f88daeb5ef873..d9b8714f01beb 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -366,6 +366,10 @@ int ksmbd_vfs_read(struct ksmbd_work *work, struct ksmbd_file *fp, size_t count,
 	if (ksmbd_stream_fd(fp))
 		return ksmbd_vfs_stream_read(fp, rbuf, pos, count);
 
+	/* The access granted on open can include FILE_EXECUTE for a write-only file */
+	if (!(filp->f_mode & FMODE_READ))
+		return -EACCES;
+
 	if (!work->tcon->posix_extensions) {
 		int ret;
 
-- 
2.53.0



