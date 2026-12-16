Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433704;
	b=E/jJ1OW+KHOy8hp8yY/kURDtFuMSLqKc5ipMjGvbjtWhYQ54tHqNzDMeGNqeO5aA/OCp
	 3kk9VZdMr8unmLH6YFM+JVEcIXruxD6Lw0hEfLCPOziImzem1or68eNtgsVrR8yFivlaU
	 QDe7sQbQ0L6ufWYZrzauJi4EpjzYKqMUKu5QR3kk3XP+h2Or8rl18fr1w+jxdeIuf9ykT
	 08oTyxxFEOJ8/izL1z124qCcSojmF095XrtkxCkKR3RBbwYEkiDyy+PFviObUAeAbfL4p
	 ig/TJV6YKl2la+8v6ebYKFiIge11STA3sBf0xmX5QdmT3FZEZ6ntwLCo23zlC8j9+mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433704;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GyXLPNrldBUuVWG7OKbpjROCEOd9ku+EwNJsTJjwd6s=;
	b=p2ry6/9F3ORUpPfAW6C2emg9ascSbQUBZJKomMnb+EUgvMPHL6l7W9yrDN2BlhLkyy/Y
	 HCD62t7EBNFUJo1Ydwi0uXrtrce/yYygvn21vLEUgLsxDJy4YHNVbNh/DavxOhWXr6Hca
	 KEKIaNSZDUrOHMBt3XaouupD1pacdpWANGwHWXo73KbwGYXlnXdoNyD92sB1175Ygz48Y
	 LoFGTiWiUjjLD8oLbfGu7LrsIq0FArKtxCpoVILdrARuXGLZ0XJMXmLuXV12KrasykQVL
	 I0l6GqfA4oPk/WzSDv9g3XCPNDuO4j2hL4ZZ+DyhXYH7FEswzlV+W5mRC9J5PhfSxsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sinFEWrb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E7B606A31D;
	Wed, 16 Dec 2026 15:08:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sinFEWrb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3502E1F00936;
	Wed, 16 Dec 2026 15:08:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433703;
	bh=GyXLPNrldBUuVWG7OKbpjROCEOd9ku+EwNJsTJjwd6s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sinFEWrb1LoxkiWMNk6sKNk7hxJyVT0lk7Lrjdgd6Q5iSeubpfnIS4JNHJvBWGgn7
	 AHk6PALZt8ONCjGrnGBZFlrU/yDbUrdHJcK4292jg2F8YOyGrXGAD98RPeFUMfs/O1
	 z8BIiioxJ4UoERRqMXbkr3Se3YVVEUe7CFS9elsk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	on Sim <tlatkdgus1@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0300/1124] sctp: validate SACK pull length against chunk length, not skb length
Date: Wed, 16 Dec 2026 15:40:41 +0100
Message-ID: <20261216145349.961094514@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index 64519fd8f9433..6a4205de0aa69 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -6372,7 +6372,8 @@ static struct sctp_sackhdr *sctp_sm_pull_sack(struct sctp_chunk *chunk)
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



