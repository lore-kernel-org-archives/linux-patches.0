Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438269;
	b=l3yh6eooLA51KdZj4qcH+ccA8GpxX35f9BSE2f6XokFrmtQ/0cFQ4ejyzRPEIo0SwlvH
	 8VN1ekbV5jrjDVJI+YRxgzsaEi9xIT9v1ZXmApaWLdhT/l25B3sCD3FWDQgZBzNFen7p8
	 IBY4qoQEN0VIvvYIk5wqgMnf1vLv2Zu97oqZyi4dnkpcVMGfdGf2Bvbu8DI/vEQa2xVaq
	 74lf5NzJe4lVr6HK6xItPUozOtZ91RcioKAsDZZYlG9x+BAxfZskrXQPW3Cand/aBVMaQ
	 6bKXcWAcRcf7uwd6T5gqhqRSjyBfKoaT5T+biQgP48DuX8emVGtT8l+f08IEaJPd2KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438269;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w4pCeIq5W9i2rs5ZMzDO7ojavtqiQrDCjyqbe5lZpTo=;
	b=wpWChISNp8o5jiXiytxQiJMOzzGz2bycnEX6OWVG0uUy41jNwPsHQwEfZ5uu/1XraIj5
	 /Vkf5DnjBmN70stOK6MSRfdmwUiFSGQg3UPsVwWKxN0hvWz7JAXlUrhnvGHgQoIMTaQXt
	 qkXNw2yGh/EBz0eKIXMjyI/kE7ogkMK8apxx/RaQM9Vd5mp9rCW4OX0LXrdB5hv7yJNBF
	 XGNnAZWPyCp58qKq5jzhJWJRyeKFCX0R1nvvgdGT27q/MQp3TBudG+MyI0bmeM903MpvW
	 SrQQ2tFRxXJGbd87ozHm3xgphzfiEHWFFWfa6m5C9nRq/t5h9RnWSUBhcAR7HkoCK7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Iydcu3qs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB76606A31D;
	Wed, 16 Dec 2026 16:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Iydcu3qs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E8241F00936;
	Wed, 16 Dec 2026 16:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438268;
	bh=w4pCeIq5W9i2rs5ZMzDO7ojavtqiQrDCjyqbe5lZpTo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Iydcu3qsa4Izdse0mHqUwE2elpgTk7pf3pzpXfGWhlz4700WXmZIvXshtlOF9x1QW
	 fgPA6RrTArnbhEeqCJB3Q6X4fgKly5ywfu3yd05yQj/I4Lt5lSz5uDL1uYdr5hcCb9
	 zAmyjUbKzmAGvRmVP5e2ewCQFiAY5xUS70pdHizU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	on Sim <tlatkdgus1@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 283/986] sctp: validate SACK pull length against chunk length, not skb length
Date: Wed, 16 Dec 2026 15:42:22 +0100
Message-ID: <20261216145336.130125481@linuxfoundation.org>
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

From: Xin Long <lucien.xin@gmail.com>

[ Upstream commit 533ec433efdc11196f438da90d683053a57257ff ]

sctp_sm_pull_sack() derives its pull length from the num_gap_ack_blocks
and num_dup_tsns fields in the SACK body, but validates it against
chunk->skb->len (the remaining packet data) rather than the SACK chunk's
declared length. A malformed SACK with an inflated num_dup_tsns can pass
this check when subsequent chunks pad the skb, advancing skb->data past
the SACK boundary into later chunks.

This misaligns the skb cursor for subsequent chunk processing. When an
AUTH chunk follows, sctp_sf_authenticate() reads and compares the HMAC
digest from the wrong skb offset while sctp_auth_calculate_hmac() writes
the computed HMAC through the correct chunk_hdr pointer, bypassing the
authentication check.

Fix by validating the computed pull length against the chunk's declared
body length instead of the total remaining skb data.

Fixes: 730fc3d05cd4 ("[SCTP]: Implete SCTP-AUTH parameter processing")
Reported-by: on Sim <tlatkdgus1@gmail.com>
Signed-off-by: Xin Long <lucien.xin@gmail.com>
Link: https://patch.msgid.link/3fbf59d17a91c46098e3d4115e06987918b68c45.1794495702.git.lucien.xin@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/sctp/sm_statefuns.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
index d747fda4fb60a..c4507590223bb 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -6369,7 +6369,8 @@ static struct sctp_sackhdr *sctp_sm_pull_sack(struct sctp_chunk *chunk)
 	num_dup_tsns = ntohs(sack->num_dup_tsns);
 	len = sizeof(struct sctp_sackhdr);
 	len += (num_blocks + num_dup_tsns) * sizeof(__u32);
-	if (len > chunk->skb->len)
+	if (len > ntohs(chunk->chunk_hdr->length) -
+		  sizeof(struct sctp_chunkhdr))
 		return NULL;
 
 	skb_pull(chunk->skb, len);
-- 
2.53.0



