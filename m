Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869783;
	b=zvWNiCIB+E2BXdmUimbMBTDyK/wsqePJF4CE1IDyL92716VecHKMRkfzx9jvtugaDh+9
	 mBzYQMh23l5MjaYCtmyBfyQr6dnkrvVJ6qNXCMvsREpOyZOUOYFa4ERkIMc50/1fxwQrG
	 h1t8RJmdus288z3FXFnP2NZpLvqpey1OU731D5ERbNRcSC/Hgv6lu010emjfIA6hzXM/4
	 YFQivGfMBRRQMdMRNU2cCrBYQKAdk7gUcVUNz6DI6v1nNSV82kbly5j2uIG1rr2pT8xAr
	 ugUGt5mmLnHFIp3qu6o/PV+x0y1NkkPENEtaglFPxf0qInCZ2/hG+jI1ahVs4/VcEWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869783;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RuNzDSePKR7jDMUBHJmD/9BVGb4xQ1qooUqv8NRWRi8=;
	b=WrjqhyZsgv/lkKvXp/CWXmCyl6sAudfeep22gAiOXuONFLYGYfM/yRv3XVjOTjeoFaTB
	 OZ4hs0BIM2R0RHaFNUUHXhVmgQibcGCEpDEofPUrGiaWANM22GN4BeJGuZ3+bJZKIgtVN
	 40P+w77pi5/EpQbecURazTWn0AXCSCcBYX8dVqKKlEjFmoVnkiJDc2FWNGGLH4d8aB+E8
	 8HS5GfFGeQDlNcf+Y0iLpzkUBkZEN1vCWwmRzF191nxWakVxaIyN4DcuFayTDbIgkUS5v
	 lQOxHvmOTfOWlFhvEJVc2ZIKIa8LWleXZXaRON3jOXbPjqiN4XebMvjVCA7DTozE3xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O9QJeNfZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1561A606A31A;
	Mon, 21 Dec 2026 16:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O9QJeNfZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 714221F000D9;
	Mon, 21 Dec 2026 16:16:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869782;
	bh=RuNzDSePKR7jDMUBHJmD/9BVGb4xQ1qooUqv8NRWRi8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O9QJeNfZ44OU2DnQAsFDU8Clb47NYabyoJiAfoURobuKN4fC5O49U/neylsMYs1Lm
	 ZT5hF7Vi0CGi0yMyRjLaxM2x+TmVLeLwwPSLSbGUPQTyYda1DsOYfrYvihbien+39Q
	 S0cHomAVpU3QhQyfrjnu9VSriBpi2MCioNkLF87U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 129/336] smb: client: count NT transaction offsets from the SMB header again
Date: Mon, 21 Dec 2026 16:51:10 +0100
Message-ID: <20261221155106.334430894@linuxfoundation.org>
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

The backport of commit 83d0d5e0ca22 ("smb: client: validate NT
transaction response layout and offsets") took the upstream code as it
is, which counts the response length and the parameter and data offsets
from the start of the buffer. Upstream can do that because commit
83bfbd0bb902 ("cifs: Remove the RFC1002 header from smb_hdr") removed
the RFC1002 length from struct smb_hdr.

In this tree struct smb_hdr still starts with that 4-byte length, and
ParameterOffset and DataOffset count from hdr.Protocol. So the length
the offsets are checked against is 4 bytes too large, and the parameter
and data pointers that validate_ntransact() hands back are 4 bytes too
low.

Count from hdr.Protocol, as validate_ntransact() did before that
backport.

Fixes: 520b48753e3c ("smb: client: validate NT transaction response layout and offsets")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/cifssmb.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index 8a9352ddfb6c8..21f8149b72e33 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -3750,7 +3750,7 @@ validate_ntransact(char *buf, char **ppparm, char **ppdata,
 
 	bcc = get_bcc(&pSMBr->hdr);
 	end_buf = 2 /* sizeof byte count */ + bcc + (char *)&pSMBr->ByteCount;
-	buflen = end_buf - buf;
+	buflen = end_buf - (char *)&pSMBr->hdr.Protocol;
 
 	data_offset = le32_to_cpu(pSMBr->DataOffset);
 	data_count = le32_to_cpu(pSMBr->DataCount);
@@ -3776,8 +3776,8 @@ validate_ntransact(char *buf, char **ppparm, char **ppdata,
 		return -EINVAL;
 	}
 
-	*ppparm = buf + parm_offset;
-	*ppdata = buf + data_offset;
+	*ppparm = (char *)&pSMBr->hdr.Protocol + parm_offset;
+	*ppdata = (char *)&pSMBr->hdr.Protocol + data_offset;
 	*pdatalen = data_count;
 	*pparmlen = parm_count;
 	return 0;
-- 
2.53.0



