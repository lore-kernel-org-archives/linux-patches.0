Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443932;
	b=3BOh4+aVPr4nUtnDiHDQnlBCwY+TQGiy4B52sAZfPVlwb8cUo9mtdv38R7TzyP5H3DIM
	 Q64ghRuxXaAVeRsprXItYqw3p1tjqjWpYkBeofwtHYQvt4uuNm+RgbEvVj+TzPUZW5Pqv
	 LBJ0dLF7b7jUmz0YAvVfWcMprfbdlQ3IizefV4RFF4fLSuNNvEauW2kKA/YRAAXyDUlA4
	 waQt75NIoGVU/oSTgbTDYiA2HOiK3W35ONLGaya/UEzYjMDehbse7diizz2TwIoaAwSop
	 Luw4ISFDnYkbbv/ivNXL/FYJChzWD0EXLBcApBgi/KS+KTLkXb9gnylRmKSLqndcYhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443932;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SB8M+3JVbovNg/QsWoP9k53D/eM9Typ6MwSLG0nuCdE=;
	b=yXQ/6JLs15EC/LIcN6AYOaTJErFm1H+lOKvCejbkKm68LUJlfQ7H6+MlqZgxFrD4r86M
	 yzryv9l1EF8Yz0gLgAtSHo1HFqAc/vhu3fjrhVoiQkLBn6T3VwNvI2hZNQN0RZpWlI0tT
	 a7JZIQ1My7TS3hLzuSmQY54O6SI/hUWXjUIp9PXxk5/E93nsgF4JWfU8IeGcbki8Pumwc
	 iLA+2BAE8GZpHve3X+uyfIvjuebxigJgQFHV6Zo+41zWoba5RxdViuf25mG/hCNmTsK4v
	 9Tl+knTkAVB1skJcOEJ6s56RIk1GzYslJIb7nsdsO7yERriS6kM/ysLDvMF5oxsP/6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=px1x2YWf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE65606A339;
	Wed, 16 Dec 2026 17:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=px1x2YWf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16ADC1F01565;
	Wed, 16 Dec 2026 17:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443932;
	bh=SB8M+3JVbovNg/QsWoP9k53D/eM9Typ6MwSLG0nuCdE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=px1x2YWfmyO57PJPRwct5tu/nAz9qbjGGh2+/8Axhm4ds3xAKrSqOa/pivlX6/Ja2
	 k2D0Cod2uyFVD2NoVr3cmVJvaPte4GvB3oebVrJyags0Ca8aKpKPoaMFW/rKV1bHGM
	 h4FpGSMsiuLQlhx9DRoLKCx9mVFR/7yFNUUOUDZs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 561/631] memstick: mspro_block: dont hand a finished request back to the host
Date: Wed, 16 Dec 2026 15:52:17 +0100
Message-ID: <20261216145309.127148468@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -709,6 +709,8 @@ static int mspro_block_complete_req(stru
 			__blk_mq_end_request(msb->block_req,
 						errno_to_blk_status(error));
 			msb->block_req = NULL;
+			if (!error)
+				error = -EAGAIN;
 		}
 	} else {
 		if (!error)


