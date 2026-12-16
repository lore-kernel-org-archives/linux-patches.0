Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441026;
	b=o32rmmH3Xu/hklzYqFjRx4Cu64/o3QbjQ1Zaxp4CPq6EaWSlY/ml5+NYNT3/+60czbmP
	 y3s2Q2u/KdZxfkA5TqfRi12M/d31pmkWBInGDP72/QFAHHidC28LY33lmxiGSBJJ2kMtF
	 vQ08zr79YEvlFMBllVXOrF6cCDPb/T01nymm89kWCCbmF1VyPn+RsJb3OdbXxrwnfr9Ch
	 rtfanYds3dGoXWVEBL8X8M39a7d0R3ej91sn1s96xhhfWg+77MINRCiu2+qIiyxbYcMGy
	 piUevh0Ap+k+1kYhIgDwV0byPTfLCHldYcTZjSbrSOfsxQEEeNNJgrykczro78ODf/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441026;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M3KeaNEZHhSnORXZhg3uthr1I+9YGupKNd+HW+lQdZc=;
	b=Q8TLkjrdHHCbaD6EqhNSJKNMOGgO8HPmi4b67FVzeuXRATFHmf1fnJXbamf936q8/Pd7
	 IhIuC78jNotzyxgvc2aO7Avbd9KAkH+vHKPmuaZffFYEd/9/plHkanGTazuLH/wi9lEYU
	 kAM+1BCWsRELOcAqTiUGgUfIFYjT6NWzTJ8uUXoZ2nRbDdsis8CI22YT5EXZnI5cUvM75
	 lZ3Wl++/7XTVZ/GgzURQ4+6kM0DbkO7aanR4kV88GXuIRy0152Ili8h8a3YXD9mekfWnK
	 Gp6H1ABTxPslF4hpU0GyWaYaxKOsH1WivsRS4I/zW/iSfH6zMg597csBxMS3ByY21pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BR69Ew2K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A020606A31D;
	Wed, 16 Dec 2026 17:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BR69Ew2K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E5391F00936;
	Wed, 16 Dec 2026 17:10:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441026;
	bh=M3KeaNEZHhSnORXZhg3uthr1I+9YGupKNd+HW+lQdZc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BR69Ew2KEVIvVj7OyAzGyHQwl3S0mXXQbh56/XQRiKqZQWQwXkKVkdMSz5+45kkCM
	 tSX1IZP4UlONGHkh9jrUzDYxxVj4JA+ZRhTdK+/nCRgubgyBcXWlTmqYmbNdQmCsvc
	 87mahyMZLie6PXbbpr/scEAEE5QlfiQBtGGG6EZM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	on Sim <tlatkdgus1@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 278/747] sctp: validate SACK pull length against chunk length, not skb length
Date: Wed, 16 Dec 2026 15:45:48 +0100
Message-ID: <20261216145313.413627135@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 1fdb53983a857..339920981a575 100644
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



