Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442946;
	b=HJshR/D7hPrvtrgeWxtMpXBzoElKrVwC7PKxZmbVrqB8GmLgF2Rpb2AZ4Cc5iVa74vS4
	 A+7P0Id//ooMqCSeySnI54dlnzCNHC2QWeWlr3l/dvnKV3eLPJgDioAut14htkswjx2Um
	 Ci7vEseJE1vYz6dDMlttBGnuvYH4ANuHnRLjFh/Wp57cIzEAa4tOHoVfcXMI2J0lxSLiO
	 ZC0jo8MkpvRZsoH7qHikRMFdmF3UuqB43/UH8fz7A0q/NWgU88lSdGKGV3a43qkfEOmMT
	 GvZZEHhCAbmb7GjmR3jUn8yeS3LFFAF3Y82oE62eIrjuMi75PvSFArTSw2u40UZ1URg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442946;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7LZOhSl4LkuRVw/uWYuJsN8N1PhWNvadxO1nwh2OUM4=;
	b=yjEwNx//Ey2IWC+wO0nY/rUJjJHVhMldRlGPfy3ZJWEOCSYqZ1x51gnyD/IH4zQjpuw7
	 CagiUNCbKoXaj0QtT8ddQRjiRMD51uIiQR1dr/PNtq0HoBSYTGl8uVkNXTbNOz5G8rLKV
	 FprccRxgK1V+OAqLnsf/rRB+w7dWaiS+O26VLIlVTy9lRY/3/lvpeZHPMoMDvN+h2GttW
	 /s2tGUPMjuLEN5sbn9OTXniXzSBS79VREbHRdQxiRAnb5suxbRwkqnKWhg8m9vHOD6bg8
	 tPgHIKOtAlSTvAlgMySNUCH2IawrN2UhXZSbeH/vxsP6feFr3LjO2dL6nnowMXkf4Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wJKTd+Oo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FDF606A31D;
	Wed, 16 Dec 2026 17:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wJKTd+Oo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C54A1F00936;
	Wed, 16 Dec 2026 17:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442945;
	bh=7LZOhSl4LkuRVw/uWYuJsN8N1PhWNvadxO1nwh2OUM4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wJKTd+OoPQwvfR+MMp0SbpRvBMgpAQSFAkh73FJw1S01qZTutZK2roRK67MExrgLl
	 1K0SUyug0DbdD1TFGZnQJiue0Lh4sf7tfRGgffFx9P1IepyXcqUpSblNUqVvMN0oyp
	 vjJxsePNWHiy9TzW/XVM5fxVBWVktZxMAvdk11/A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	on Sim <tlatkdgus1@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 217/631] sctp: validate SACK pull length against chunk length, not skb length
Date: Wed, 16 Dec 2026 15:46:33 +0100
Message-ID: <20261216145259.891539428@linuxfoundation.org>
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
index 111c164cbdc9b..6213c7117768d 100644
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



