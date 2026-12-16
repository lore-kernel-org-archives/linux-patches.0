Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439730;
	b=5cSHKxTmXQLApWfpGBaNLvuqWp+y1zVxQ2SrRr9a2n2EP5cwqOYDeEN1/U+FS2qDpMSe
	 DXf4AIiFq/BxeNUnVo9faBVG5sTsW+p/QeVeKNn2AnDQNJLpZOD0FBsFi7HCPM7SHS2VC
	 Q0/VzF8cl83qmjk+HAjVGxMk/QaQZPBOeL7queICMXutaBQ6L/rx3kLEuKoFWBGIDDfl0
	 BBQH1b6pQd9sfTQFKbUxeM+huhKz11bNU7r0msFnkNTHBvNkId6khq7R7lmQH13Bwvhcd
	 BGTRy+14o/byJo4hAa6RkKmGM7gf6PyrXyIBA9mYer8JDDBWtyHgoha7B12V5dOipug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439730;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z+85H6SLJuszdLWTwnuGWm0DwnK2h4UU2io5Mp5buLw=;
	b=T8jZkACkawObimnC5ADC2BQfbKgWxHcmTQq1+FlenWkcEML94yB5PGDePYTAzR/8x/KS
	 yIl5jrYWypg9dyM9uMjyt4M+9l2o+5wWKJPbYt/7I5nBx/CM19TaKCj8Dx/TiRL4aEg34
	 KPtfiQRJarZF2m1W+0ZTe2aGIHjg2o43dcU8kR6uMFd8i3A8+9kpUUD0crEge8KhrUnot
	 1f2BwGaLXvY0AcZ/MBcgFNnVYdcqQAzwf+u46u/Fm6ZJdhbu90zwpdWzoirbRB8YDlSDb
	 gWtnyZhfiOwT+pMmdC3N/holM+OezAYRsRkBeyNSgUJwQhCgglBqbICCDDtUo1t+Rvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=opkYSfhp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAA9606A31D;
	Wed, 16 Dec 2026 16:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=opkYSfhp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9B611F00936;
	Wed, 16 Dec 2026 16:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439730;
	bh=z+85H6SLJuszdLWTwnuGWm0DwnK2h4UU2io5Mp5buLw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=opkYSfhpmF0iY8M1UDKVhJOkTtZlsSmRSEGh7tk5mma6bpaf8YQv42S/PRVPTMM9I
	 APG3gDZXq/Z67d0IkS0+sJTXGqE1sq62F+H6fckLd6i8Pwp9vGJ8viOgT1qh+G2Yze
	 fzYTFIoiWGTY0G4YB5VgC4zW60GvCr+mkC8xqhXY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 763/986] memstick: mspro_block: dont hand a finished request back to the host
Date: Wed, 16 Dec 2026 15:50:22 +0100
Message-ID: <20261216145347.208876701@linuxfoundation.org>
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

From: Ho Jie Feng <hjf3108@gmail.com>

commit e9003c64510d41ffd1cd4ae1bae11648571587c1 upstream.

When a block request ends, mspro_block_complete_req() clears
msb->block_req, completes card->mrq_complete and returns 0.
Host drivers take a 0 return from memstick_next_req() to mean that
*mrq holds a new request, so the host issues card->current_mrq again
even though it has already finished.

At the same time, msb->block_req being NULL allows mspro_queue_rq() to
pass the check and queue another request, causing a race condition
that rewrites card->current_mrq while the host is executing it.

Return -EAGAIN instead, as the function already does when there is no
block request.

Fixes: d0be12274dad ("mspro_block: convert to blk-mq")
Cc: stable@vger.kernel.org
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/memstick/core/mspro_block.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/memstick/core/mspro_block.c
+++ b/drivers/memstick/core/mspro_block.c
@@ -706,6 +706,8 @@ static int mspro_block_complete_req(stru
 			__blk_mq_end_request(msb->block_req,
 						errno_to_blk_status(error));
 			msb->block_req = NULL;
+			if (!error)
+				error = -EAGAIN;
 		}
 	} else {
 		if (!error)


