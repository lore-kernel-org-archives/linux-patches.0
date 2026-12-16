Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444853;
	b=WAO92ItRFrJg+5iM6Ybn6U1GsC9TChtRK2zaFHYDDXwYcBdKehWFccCtTWYK46VYYNWG
	 3vJYT7Tx/ouLpn6AclNwUxLCNvqDCNe5p6HB780AG1C92pDh61SK8EJMRYBpWpQ0jxy3S
	 vS5bEas6AHVMw5uN8WV6YVex67gxpyzvKFpPSGj9GqhkfZuEYeFOOGoXLvYijXkEra66d
	 q5gyj/gjvCNAFqpaCXH2sxXKItidp2II/G1zDsM7BZQJTx3oGrJef0Lih+FOTMb6aic9j
	 +E/pjsg8k5UFFahOs31LUvvZgmGYXI4EZTk+Ob5KunexBbdEpYk1X5JfJ0WjEuX9lxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444853;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AJd0e8f/PEm4oSiQZtydZjLUvaEZy0AoKGExvnrzp00=;
	b=dL/Wq0tFrSwRjT+xr0E7IY8rKZUz4EA2tME7MBC/XpQOvNNNNvdoSVbMTLGmVJDUTcGq
	 aLgKIvkjuIa5G8haozvs0SwdsEjTttG1KkskGEMg/+a2xo5liTGEEr3Mx29eVHrsvcmN/
	 xlyc500wFlS+C7/1IKZp+F1PD4sSI8IVkxwiRElFDTT+2fp3gVkMWfvtQ3u+3GtoqoAnq
	 2kNF2iUzxexmWqmUW+WsZpMr0S7jRpzWr+z57kaIXddrMPc4OBhwB8b5GFzfz8qf+GiwC
	 85OzTGcDeAg2lEUWMC8BZVOxFZv65+iBYVgDdZi/NOiD346TyKHbenmi/xmuzjNwc8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y4YBaYWj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF26D606A33B;
	Wed, 16 Dec 2026 18:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y4YBaYWj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17D5B1F00936;
	Wed, 16 Dec 2026 18:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444853;
	bh=AJd0e8f/PEm4oSiQZtydZjLUvaEZy0AoKGExvnrzp00=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y4YBaYWj7HovDjgjVRDU42B1xHlj/E++gRHdzhQrRq6EMwK7sdZLz+Pvek+LTAgRR
	 y31hwC502OMKdOiKundQmvnkQRkuYgUMw+WrNvdxywHX+nsaPOoABKWo5lfgy0LxDN
	 9TA3XWIYJAa0hCyLizHh3X/rzlIM5rPCkspi8PQs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	on Sim <tlatkdgus1@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 201/540] sctp: validate SACK pull length against chunk length, not skb length
Date: Wed, 16 Dec 2026 15:47:38 +0100
Message-ID: <20261216145251.733992617@linuxfoundation.org>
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
index 628745685affb..b9aab9ab053af 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -6368,7 +6368,8 @@ static struct sctp_sackhdr *sctp_sm_pull_sack(struct sctp_chunk *chunk)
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



