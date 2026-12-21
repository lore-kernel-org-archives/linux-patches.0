Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869488;
	b=Ni0OxTom0EknD1ifKDfmFcfaTFuHslaBJtEThMGGy/duYdQ8BM2wjCODzmUmrDwySjnf
	 LCU/RXuQQTupU+0iILajcRNg+ga1y5xi/PuaTjxCWLNeBgyYLBL2zBScthFx8dm1eBpLI
	 vB/zygefle3kop2JlGZP3Hw4pLBC9yH298fpgNx0sf9SYAL9Ihg52Gxxo2DViu9i+W0ZM
	 rGGko6xaBV+bA1dMmq377dqI+ZRPp+YyaH/L2KmmQxQknaxNbKEi6DkP3/yzP1d8tuh/F
	 Pm+I+noJmtAmksB4WYTr+elSoq0Z5+tG4GW1bJklePzvp37DI3y6e8s9N2ZC+kzvBnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869488;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DThB8EW/v++BGe1gZFA3GFNKBn9+UBmaINZaZcnLtNY=;
	b=S39j792wHzSCrdvs4pQMkFyOy/2+lNw/fVd8hOZNrHr1Cp240ty4uz2kiyOt188OhXVR
	 PFariwe7mq8YYFSW73eYOKkc/WAUxYdNFB75iwzT/Imu0VDAoCv+6AUjivMWYk5/4GO9y
	 Ldjp//WzkWsto2AcrG249wGhJGrfSN+lMlTZTWdqD0pjypTgOFG5iclMjwylKmPfZACQf
	 HVfiED2MYp8Z80shofUULKC/ashjAFSW6MY/Iy1TYOEM/oj1LPcb7opq5x61gUS9WJIMP
	 bMUYY6TmdU/UJ20ocqzWNHtfjAqyRWozqbSn8suArZrci8lBxB5bn69FhLJ+VmH/BAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OY5sQ+dZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 413AB606A31A;
	Mon, 21 Dec 2026 16:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OY5sQ+dZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2F411F000D9;
	Mon, 21 Dec 2026 16:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869488;
	bh=DThB8EW/v++BGe1gZFA3GFNKBn9+UBmaINZaZcnLtNY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OY5sQ+dZ9yHNoTXhdzRKkmeMZzOJThWNtcw2RhJeKaNPk2/r992aGZ+f6xggw59p7
	 nF0HULzeTQTgpCCM8FqIWf+TDScZ5IRLxiiYwBJ0KFvMxXIETgrG9W8qGCxtt3d71l
	 nq7eWJfF+pG48dFK08a2wcBzmkdRtNOHkmpIXz28=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwon.cho@skku.edu>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 6.18 056/336] splice: clamp an over-reported sendmsg result in splice_to_socket()
Date: Mon, 21 Dec 2026 16:49:57 +0100
Message-ID: <20261221155104.627849983@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwon.cho@skku.edu>

commit 3b6bee7159cf66ac984c6e357780f2e3d2ff008b upstream.

splice_to_socket() hands sock_sendmsg() a bvec iterator of len - remain
bytes from the pipe and then releases pipe buffers for as many bytes as
sock_sendmsg() reports. A packet socket with a TX ring sends the frames
of its ring instead of the iterator and returns their size, which can
be more than it was given. The loop then walks past the buffers it
handed over and releases an empty pipe buffer:

  KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
  RIP: 0010:splice_to_socket (fs/splice.c:827)
  Call Trace:
   do_splice (fs/splice.c:863 fs/splice.c:1304)
   __do_splice (fs/splice.c:1386)
   __x64_sys_splice (fs/splice.c:1583 fs/splice.c:1565)

Commit 2d956723e82c ("fs/splice: clamp an over-reported write_iter
result") does the same for iter_file_splice_write(). Clamp the result
to the bytes that were passed to sock_sendmsg().

Fixes: 2dc334f1a63a ("splice, net: Use sendmsg(MSG_SPLICE_PAGES) rather than ->sendpage()")
Cc: stable@vger.kernel.org
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Link: https://patch.msgid.link/179607207060.562302.2730435649142138817@skku.edu
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/splice.c |    1 +
 1 file changed, 1 insertion(+)

--- a/fs/splice.c
+++ b/fs/splice.c
@@ -889,6 +889,7 @@ ssize_t splice_to_socket(struct pipe_ino
 		ret = sock_sendmsg(sock, &msg);
 		if (ret <= 0)
 			break;
+		ret = min_t(ssize_t, ret, len - remain);
 
 		spliced += ret;
 		len -= ret;


