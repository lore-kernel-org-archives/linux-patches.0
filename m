Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869578;
	b=5hMLkjh0yYF7RPk7jPSGLGnlRZhY/onovua7XHF7lpE+GPdQ7aORtFZs+/NVb7ey+Pt9
	 eCqJdbGIwnouxxlxUlvPL9KcMC3wviVx1MiG5iwooXUXJ5r/KUK6N/XFj+NuidwutCeWu
	 7/zNGulbSPLazRK2E3kMYyJ0pOoF6Z+ypXuCEA4BaeXt2syzYQUPvEd7Q1LuZltRvAkCS
	 3JXRCor83PG/NNSh5VY+6F/lLFd6BD80Tn7jr82oWw0pCuLqhQBXQfjuWzXEklGfPuaHO
	 dsrOTCpaNeVj5MMlaDTFNzUgoW2bR0M2lL/vN4MW8ZDwjT0jqcv0h7Aok4zLdJu8Iwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869578;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tz+bwqR13IPHl2g4zw8/Knp4MmEJFNuddS1seyBDABk=;
	b=DaGqWb1lCX+/zTTg0lF1o06M48ujG1bq7gqUPKNy2rUVbQYLf8m9J3eHZKw2dekwz5Wf
	 EwHoBAy49vMEPZdF+B1ilA7ScCCBwpfduQOD6SULb2TycM79iXaNBywJP5QmlV+KGnXd1
	 FVQ+vkXiuKEWCoRf/VS3gm61Ocyr7v9YPkxCVgr9J7HIDtp7q0jgm/SR5rN4tfwMIlxpX
	 FlQZeW5svLfioNVOVu3proDzXcD+50MuPIlgM6rayGq+pX8t8y0PD22RV0SEbNutkOh/2
	 aPaMO21C+FXdWzfFAb+pbu+KpV1SxK8OEWjeosiXlhlrqr65g5y1HOa4fqrAjrzdqsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bvo9dlru;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E338606A31A;
	Mon, 21 Dec 2026 16:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bvo9dlru
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEADD1F000D9;
	Mon, 21 Dec 2026 16:12:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869578;
	bh=tz+bwqR13IPHl2g4zw8/Knp4MmEJFNuddS1seyBDABk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bvo9dlruipDfGlBptqZ2ope7vDINsn+YQiYFOvNWrHeuMx5VE/S6743sxCYtHGdf7
	 oYVDPGrLxUoQQlNVeoFt+RDaBR3X1ZYYuKMkDpkUq5R51QwNxDmeEFs1IDfhQkX/ZH
	 FYKkPRALL/sc2v+57H5oPJcH0flWmoJR4C3S2eEI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hui Peng <benquike@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 093/336] io_uring: zero big_cqe for aux CQEs on CQE32 rings
Date: Mon, 21 Dec 2026 16:50:34 +0100
Message-ID: <20261221155105.494118908@linuxfoundation.org>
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

From: Hui Peng <benquike@gmail.com>

Commit f11a16c8200189a3752b5233092f88503969166d upstream.

io_fill_cqe_aux() only clears big_cqe if cqe32 is set, which is only the
case for CQE_MIXED. On a CQE32 ring every CQE is 32b, and the extra 16b
are left holding whatever was in that slot before.

Clear it for CQE32 rings as well, like it was before CQE_MIXED support
was added.

Fixes: e26dca67fde1 ("io_uring: add support for IORING_SETUP_CQE_MIXED")
Assisted-by: LLM
Signed-off-by: Hui Peng <benquike@gmail.com>
Link: https://patch.msgid.link/20260919203516.2581409-1-benquike@gmail.com
[axboe: split from Hui's original patch, edited commit message]
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/io_uring.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 433826cb048a4..56b376cf75d5d 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -921,7 +921,7 @@ static bool io_fill_cqe_aux(struct io_ring_ctx *ctx, u64 user_data, s32 res,
 		WRITE_ONCE(cqe->res, res);
 		WRITE_ONCE(cqe->flags, cflags);
 
-		if (cqe32) {
+		if (cqe32 || (ctx->flags & IORING_SETUP_CQE32)) {
 			WRITE_ONCE(cqe->big_cqe[0], 0);
 			WRITE_ONCE(cqe->big_cqe[1], 0);
 		}
-- 
2.53.0



