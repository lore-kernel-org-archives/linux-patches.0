Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869493;
	b=D4JHXAFR2IKEl88fS1UWF6T+VZIBlVqOfyM+2Ua2hSX/0+pPhh6LjjCbdI9M0RUcOr3m
	 REnmmBHGeEN+980SqTbh+8js2r/B8ESMKBnQJxOvqmLJhUjCnmUQRCGFhUEQU9RzhC/pq
	 bUtSBBVXx9d/QQEy1A5i0m+0aEHjWgJvOS85a7sEVYmDKfImv/lryCG3YK3c33oE192RU
	 F0k2aUQRWzQ46eq5oNfuKeihyILH1m/Z05r/TlDqp1A+QLdaQiZKy58T1zY/pKnPpFDjC
	 7Mj+sMzYb2DZMpHdZnOKyRIZTiDakMzUVAgPkhewowgP0vymI63LkzG4ZILXxXu7c8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869493;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zeHhoXCDL4PhNSVj5jDqLEWEL3j55yZ6YJjYnopCeAo=;
	b=kc5we3L73LLMwLo4Ewzxmcav99QICmENgEmYdbUojj1PcJO/mlDbqwju3jtYhlTOpbRM
	 Yz+g//zf0YZRqQqXeVLyifeTWLLx0UVDqbtY48nSSWYTjlrLCht+3XUOW7jNENfAk21M1
	 6kKnwygQnhYu6UchIIUOWr26wDiOfMVVDdL8ZsEZzp8TNKNbJrxlDriyfun8+IoKpFSbb
	 dFy2QQyBwKSuOJfSM9LGkp03Yu0uORcqTyY70P6BbpSuFUVpg4tsn1CSQPRlnighvOAFS
	 fJRO3POsmLD029tigKzQfc8WSmk0LBhAin/VKDjXwpDRsvWurb9vOcejMHmsJNKfb9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=04Vk9Ljo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55197606A31A;
	Mon, 21 Dec 2026 16:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=04Vk9Ljo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B27631F000D9;
	Mon, 21 Dec 2026 16:11:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869493;
	bh=zeHhoXCDL4PhNSVj5jDqLEWEL3j55yZ6YJjYnopCeAo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=04Vk9LjoibCjO8urFYgobEOHDDlSx5VV3mt7D7qkoJ4eWrsFm8nHlFNEPc6eoaOUS
	 MNCedzLDPZ/hs7BnHaTZSQsCHPVwco8t3WA+r6nWlnciPdVbA8DtzfhaDi64j5ILow
	 /oOITO+HAsgZq1XlNLxxR2nOOMqRgrhnrpzpVf3E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hungyu Lin <dennylin0707@gmail.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 6.18 057/336] splice: also clear FMODE_NOWAIT for io_uring splice and sendfile
Date: Mon, 21 Dec 2026 16:49:58 +0100
Message-ID: <20261221155104.651397597@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Hungyu Lin <dennylin0707@gmail.com>

commit af992e15b9c0696f8faf51e1dd5e6b3ee186de6a upstream.

Splice holds the pipe lock around I/O, so commit 0f99fc513ddd ("splice:
clear FMODE_NOWAIT on file if splice/vmsplice is used") clears
FMODE_NOWAIT on a pipe that splice uses. It does this with
pipe_clear_nowait() in __do_splice(), which only splice(2) goes through.

do_splice() is also used by io_uring for IORING_OP_SPLICE, and
sendfile() to a pipe calls splice_file_to_pipe() directly, so neither
clears the flag. If either one blocks with the pipe locked, e.g. on a
socket, preadv2() or pwritev2() with RWF_NOWAIT on that pipe sleeps on
the pipe lock instead of failing with -EOPNOTSUPP as it does after
splice(2).

Move the pipe_clear_nowait() calls from __do_splice() to do_splice(), so
they're done for io_uring as well, and clear the flag on the output pipe
in do_sendfile().

Fixes: afed6271f5b0 ("pipe: set FMODE_NOWAIT on pipes")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Link: https://patch.msgid.link/20261209224600.4033-1-dennylin0707@gmail.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/internal.h   |    1 +
 fs/read_write.c |    1 +
 fs/splice.c     |   21 ++++++++++-----------
 3 files changed, 12 insertions(+), 11 deletions(-)

--- a/fs/internal.h
+++ b/fs/internal.h
@@ -259,6 +259,7 @@ int do_statx_fd(int fd, unsigned int fla
 /*
  * fs/splice.c:
  */
+void pipe_clear_nowait(struct file *file);
 ssize_t splice_file_to_pipe(struct file *in,
 			    struct pipe_inode_info *opipe,
 			    loff_t *offset,
--- a/fs/read_write.c
+++ b/fs/read_write.c
@@ -1372,6 +1372,7 @@ static ssize_t do_sendfile(int out_fd, i
 		retval = do_splice_direct(fd_file(in), &pos, fd_file(out), &out_pos,
 					  count, fl);
 	} else {
+		pipe_clear_nowait(fd_file(out));
 		if (fd_file(out)->f_flags & O_NONBLOCK)
 			fl |= SPLICE_F_NONBLOCK;
 
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -45,7 +45,7 @@
  * here if set to avoid blocking other users of this pipe if splice is
  * being done on it.
  */
-static noinline void pipe_clear_nowait(struct file *file)
+noinline void pipe_clear_nowait(struct file *file)
 {
 	fmode_t fmode = READ_ONCE(file->f_mode);
 
@@ -1318,6 +1318,11 @@ ssize_t do_splice(struct file *in, loff_
 	ipipe = get_pipe_info(in, true);
 	opipe = get_pipe_info(out, true);
 
+	if (ipipe)
+		pipe_clear_nowait(in);
+	if (opipe)
+		pipe_clear_nowait(out);
+
 	if (ipipe && opipe) {
 		if (off_in || off_out)
 			return -ESPIPE;
@@ -1412,16 +1417,10 @@ static ssize_t __do_splice(struct file *
 	ipipe = get_pipe_info(in, true);
 	opipe = get_pipe_info(out, true);
 
-	if (ipipe) {
-		if (off_in)
-			return -ESPIPE;
-		pipe_clear_nowait(in);
-	}
-	if (opipe) {
-		if (off_out)
-			return -ESPIPE;
-		pipe_clear_nowait(out);
-	}
+	if (ipipe && off_in)
+		return -ESPIPE;
+	if (opipe && off_out)
+		return -ESPIPE;
 
 	if (off_out) {
 		if (copy_from_user(&offset, off_out, sizeof(loff_t)))


