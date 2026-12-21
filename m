Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868678;
	b=vcPdnXfY35WknZzNfXDDhDMJeLey2L8Lw/XUamNZxzQMTgl1V6i9wE8ZZGtxM9NwgU7a
	 ubTeI3vVWjsw+fu+UePpNNbcj4hB6mtCasqya0stj7+10jRKAMIu9SYm55zyIDFS7VIpF
	 p/3sajJyaNKgwAoVujeNzwwQozPy9YdZf4pbcPYnpReI2Ud1U9AZO2zeY2kAKOYcXk/Gv
	 NrYUVu0IjGe4pEEF2pc67yqsuQakeuOqKaJLw5QYd1k54SxdgkIwliRUVEoORhwbdnfqu
	 PbBvRArV4nUYamcHur2b8m86dFwNIXN91lYvYsEQkzXsWyYe8BKfgXT8cD8yOu9X4ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868678;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zPhITTDG8mcoDUiMd6lkK3qoqf5OiJzvRhr2ku9GE7Q=;
	b=13ZAnCDTc+6XzV3DLrNWlyQ8HlNBkaksG7mVjFfVjSPTZKa5MpkJMv4VqD/EUZZEn6bl
	 ncBAdqF7OBk4YDJbdzYuOnUfTF1S9e8f7MnouLgV4xv5sya5FUTMZnU5EANrSo003fDFh
	 fZXYKmpGTfh+m/F4/z3vQGN3hk4YOfgoblIqrNQ9mf2bSB67A1NSzc5+VFl6ozyzBHyzQ
	 1CJBc+zTQSIJU9Qw4U+qCjRl5ZiDss3RU+S9NtGIQVnQFVCH0QisABYMMVrJkPZNLsiMw
	 kxtFmXvPe9/1SFqmj1t9cvIa5htOQUok/eyV1JHBYOkLzMJSbuHfjYoWjy9GF8zHNow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GsHHGcvG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2384606A31A;
	Mon, 21 Dec 2026 15:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GsHHGcvG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 404221F000D9;
	Mon, 21 Dec 2026 15:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868678;
	bh=zPhITTDG8mcoDUiMd6lkK3qoqf5OiJzvRhr2ku9GE7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GsHHGcvGsqw06Qn+qi0z4RSdnPBs368pGiXZIyhOGO8ASvQEE55X2o9m4LLVlSpsu
	 k2UUKehKi0vZvAFJvJPsg0cDZjMzzSbCqMw10iY6DRyK/l6dC5H25o1Ns2hrGbbxIB
	 7e7KJYFdJfd1rTSNpOrqZRYzigZ0fOu2+AoedurY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hungyu Lin <dennylin0707@gmail.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 7.3 076/359] splice: also clear FMODE_NOWAIT for io_uring splice and sendfile
Date: Mon, 21 Dec 2026 16:49:36 +0100
Message-ID: <20261221155107.774334014@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
@@ -264,6 +264,7 @@ int do_statx_fd(int fd, unsigned int fla
 /*
  * fs/splice.c:
  */
+void pipe_clear_nowait(struct file *file);
 ssize_t splice_file_to_pipe(struct file *in,
 			    struct pipe_inode_info *opipe,
 			    loff_t *offset,
--- a/fs/read_write.c
+++ b/fs/read_write.c
@@ -1373,6 +1373,7 @@ static ssize_t do_sendfile(int out_fd, i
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
 
@@ -1316,6 +1316,11 @@ ssize_t do_splice(struct file *in, loff_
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
@@ -1410,16 +1415,10 @@ static ssize_t __do_splice(struct file *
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


