Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380078;
	b=WGowbG2tlhW6ETykKiPYgZXQFq20CVtWzqh8Mn6OK1XhYxaW6lF85VlD4L6OM8Yrt6zP
	 qrtCTlK1eFjL5Knu4U6BY/k6pCpd0XRskIVTLcJ+YRE0Ue1JdBAGbpitE4iFgJlqWI0xb
	 j3s0YCw5rtqTPAAD/EmwzL8ZMK+V75xoeRPI/PYgEz7jywpMKd9TWMLSbDUJnzSAakdFQ
	 6qE8ln5hEEuBYBNY0az59T4OPsWoBil3fXCGQwhaLMTOGfgZXAoenOY9fUPoG/mTEMFns
	 T4vOQSoCsBMN58ZgWBtg8r5EvjsLx/uLetfNqHUTC6J+a0HnZGPKr+QPx1eVkQj3VKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380078;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NCaNgDL7Z+hpS8OaxFtr52NO+ji87bAOAZ8aOE1+WCY=;
	b=Cy2XJvUnXoZxoYMzhnW696tV2PO5ZzB/2rkrw9bARo8l9tKcdrdLdjze8d5JJb6c2Enn
	 mP3lm7zPuc16XUg63748ny03JPgTnSZg4xPjNDBoEXeJCzpyOrb5vT2HEW7Hcm+j4COUf
	 xBR7dMBsMUhYh9WFhwgDurmJpfRJ5+SAQujJ3ZX+FZZtNws3Sw8IBf5qgjYnCXoTRk/RI
	 RQxEsjr29g+x2FAmgPsYmPopaOLyM+vfOu16tC6guThCOBVl+Dmd0KdKHUkKGrMn66i4n
	 PcsXP5E8TN+kKgjkc7zlJyNrvrzuEaKauzdEuS6lg+jsYsJeBzJgf9t644TcNl4FpSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kwHGQtMN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC578606A322;
	Fri,  4 Dec 2026 10:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kwHGQtMN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 307C31F000C2;
	Fri,  4 Dec 2026 10:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380078;
	bh=NCaNgDL7Z+hpS8OaxFtr52NO+ji87bAOAZ8aOE1+WCY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kwHGQtMN8HkftqpbWN26WGvAkZVLb/LTOYS8u8xLYgDOJ8H19iPJ3T9UWZFut5/pG
	 NhhG4MDBLgHaiM0U2kNLFSV+DswIGWMNlh9l65z7G7T5g0V4QNL/UaCUYr9GTAPuee
	 tNzUtVI8ih+mT5XtwPgjcnoq9NBl9ALKznUiBG/U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 117/742] s390/cert_store: Initialize ism array in query_diag320_subcodes()
Date: Fri,  4 Dec 2026 18:59:41 +0900
Message-ID: <20261204100638.238453229@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Heiko Carstens <hca@linux.ibm.com>

[ Upstream commit 2c1f57bce05244165f406e45982bbcd036071d3b ]

The Installed Subcode Block returned by DIAG 320 subcode 0 may be smaller
than the ism array. Initialize it to avoid copying uninitialized data to
the debug area.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Acked-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index ec5d82aee1c20..375035da755cf 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -670,7 +670,7 @@ static int add_certificates_to_keyring(struct vcssb *vcssb, struct key *keyring)
  */
 static int query_diag320_subcodes(void)
 {
-	unsigned long ism[ISM_LEN_DWORDS];
+	unsigned long ism[ISM_LEN_DWORDS] = {};
 	int rc;
 
 	rc = diag320(0, ism);
-- 
2.53.0



