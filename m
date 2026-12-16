Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445609;
	b=NxlvIiOwXJ0nWpzxaSxhkSQD+tW7HKMyMpEt3RaM+KHeyqEhVP4FG6avfF02QPH2Xuc+
	 Y1PZkVlm/ne8Ve3SYDphjPMLoLmsLiHe+D4hTX7U0+tFxIOz2TZAcI2B+MuwIMEy6hTvU
	 GVTy1h+/vfk2AKEkrc8BdCqUSxshg8Kcm92l4eRQ7RmW5YriKHV8P4crXp1ysXFj9JzgV
	 kPbvstE6K/2Apmjf2hyafvbdVu5lx7FQ2Qxo4TCOeW59uqRKQ1OKNhGQogS9smQDKC1pp
	 iikOPO/142V7Ma5t5cLNeef1mvVdzA3XGYbk/8BzCrL5fZaW1fd5fH4Qy6GgA7aZ94Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445609;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LQsi3cdcQLjZ9vrTPfDlQeFJobo2uEaVv4eWQQ8slDc=;
	b=NSHABuiibHwho9LTDfvhokENk0q42HXVv6hO+c8OnrX2238c+FZBt4BwNq65VfFGTDNO
	 GIG8Att965e+4nYZ1/72MvSGbIZv1s+Lx+Tu7yZYPBI7VwT74/RuCnbVpuVv0lBnJBmVm
	 s3PzE1zSE0ZHe8kDSFGljmjuRqrBIYCoGdrJRCWYVUuRkqEDVXrBSyg7stXF5jZ6th88q
	 QaRxbIchMpep2H0PSjfkA0oF0nZwGb1Ir1r6hgK5AFeSYLaqTIAmB/tZsEiqthGaTuXL/
	 KHLOF6TTOI5xRJUYV7mahwwjHOboG9KDQOuS/mjTrLELE5Deif3iXphLRAl9yeVvPfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0zeyHwR8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942F5606A322;
	Wed, 16 Dec 2026 18:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0zeyHwR8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C010E1F01562;
	Wed, 16 Dec 2026 18:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445609;
	bh=LQsi3cdcQLjZ9vrTPfDlQeFJobo2uEaVv4eWQQ8slDc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0zeyHwR8LOva9tskKtOatAsjxV7SJEWYGvDuQRbhQUgQxwx3flqnfY/SW7M+MS+tM
	 hYlpK4PkEQsqcDZgb3x6GTW9eU8B9fPDw1ImqUr9TQcz1U0dZwGcvdN7GSEcXy0ZfP
	 kliGtQQRZ9H9EPWaufdMaTgiM2XPFm3ZCRk88NS4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.1 494/540] memstick: mspro_block: dont hand a finished request back to the host
Date: Wed, 16 Dec 2026 15:52:31 +0100
Message-ID: <20261216145259.870041717@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -742,6 +742,8 @@ static int mspro_block_complete_req(stru
 			__blk_mq_end_request(msb->block_req,
 						errno_to_blk_status(error));
 			msb->block_req = NULL;
+			if (!error)
+				error = -EAGAIN;
 		}
 	} else {
 		if (!error)


