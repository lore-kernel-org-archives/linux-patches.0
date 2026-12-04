Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385648;
	b=vlj3De0/0No/IogoJK1f1JBAJqfED1h2oknmvoVP2pGAm41xq4BWvk1OEK4tH8C4KGVt
	 8T0N2s6QRC8djlGmI6hqDHuSYr9XBC18KsJJeVo2UIYnoHPv0gHLjHfrQjtjrDyzhc2TY
	 gN8UKjDLa2/Qq91s30jmqZaA3SYgWeSm9bAHTlhzZ7uIcBrtQJFIftJgxfwwjZdAfrRgd
	 z2XZM2QWNylKGyToJd7UXOZ3XxlDrL41QQgmZI8yuMDuMpeQpdGNTOOgg7kzm6laJMl0M
	 DpjbVPbvG+4cQ2VzPg292fk8T5mGuUvruKL2Zn2z0vBCdbWL0V6q12Z83NaiEviwWmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385648;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xyhamzBpWpxxwAoQQgCoBPM1GTNXq9uB62sdCxe7Wf0=;
	b=gU8EZLhn74JLJfuYPQbA2hZcYvniKJ1thfHV4wJQjNrslgOvfjnZv5RqjP8BXw5MbkOr
	 +tpHDGghgszdzuG9NxdUTxekshQ6fCM/JZQOKvrt+7vnlhOeVvcDKdDTpELz5v+tbzeJ9
	 rBCszmZVQsfDERPdnaOldPlZbNIO3k0HWNcU84u0zfer+GKoTeMV44MrWQ1YdYp/gNsyQ
	 Ilx7MKUP3526DELQjIQ1pAN4fhm9aUBpUYfqyVqTH9NBm6jiFsaDB49g1290TOWHeHmfP
	 V9+R2EqBV5MzSvWRpE5eFOBcVEup4rGhKDDbhIMBRMLyBfFGsWuY0SD8Klg/S5SGX8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=USIJ5NYN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE12B606A322;
	Fri,  4 Dec 2026 12:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=USIJ5NYN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 678CE1F000CE;
	Fri,  4 Dec 2026 12:00:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385647;
	bh=xyhamzBpWpxxwAoQQgCoBPM1GTNXq9uB62sdCxe7Wf0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=USIJ5NYNe98jTDAkLPMKBFb9DHTmF5JYwZTxuGo+yPXajQGwTOCjQymY6YlbSjxfM
	 q6ASWRzGl3GlynzthZZWEWJkoyFvb93cvuHgBIwv7onjle6HRFZ1Dk7aVlfiDU7MJ3
	 LbOA173rmjGhjKPNDaSBTNuh53hPiG+7q6+uMG7I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Yifan Zhang <yfzhang23@stu.pku.edu.cn>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.6 0593/1167] smb: client: bound invalid NTLMSSP signature diagnostic
Date: Fri,  4 Dec 2026 19:00:20 +0900
Message-ID: <20261204100717.501748721@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Yifan Zhang <yfzhang23@stu.pku.edu.cn>

commit 0584b02669c3e76188097174b4f25ed13723e94c upstream.

The NTLMSSP Signature field is an eight-byte binary value and need not be
NUL-terminated. decode_ntlmssp_challenge() prints it with %s on the
signature-mismatch path, so the diagnostic can continue beyond the received
blob until it encounters a zero byte.

KASAN reports:

  BUG: KASAN: slab-out-of-bounds in string
  Read of size 1
  string
  vsnprintf
  _printk
  decode_ntlmssp_challenge

Print the fixed-width field with the bounded hexadecimal format.

The patched kernel reaches the invalid-signature path and returns -EINVAL
without a KASAN report.

Fixes: 0b3cc858003b ("[CIFS] NTLMSSP reenabled after move from connect.c to sess.c")
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Yifan Zhang <yfzhang23@stu.pku.edu.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/client/sess.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/fs/smb/client/sess.c
+++ b/fs/smb/client/sess.c
@@ -986,8 +986,8 @@ int decode_ntlmssp_challenge(char *bcc_p
 	}
 
 	if (memcmp(pblob->Signature, "NTLMSSP", 8)) {
-		cifs_dbg(VFS, "blob signature incorrect %s\n",
-			 pblob->Signature);
+		cifs_dbg(VFS, "%s: blob signature incorrect: %8phN\n",
+			 __func__, pblob->Signature);
 		return -EINVAL;
 	}
 	if (pblob->MessageType != NtLmChallenge) {


