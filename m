Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914158;
	b=VjKodgYjnUuvFLQVjVuxAM7gsB8aadGgkyWM7/DDjDZO4E4xUa1rVklh3G/2JGfZbF3+
	 rlWiJghqgGiJe2IfxXv0KAVEjemBRxmzv8C8ecmlrDrzJ/vW27dGr7EckrwegA4UNfNbR
	 VgNZXtrVT9v71kTQqdyLgy4SMQEfN1ayvfSVNzEo3cErPyxhFjguDA6JLK6Od4XqDzxbF
	 UN/wfi4KKdcp7Xpv+rECPUcT9lcwVLymb2VoH+omt0ZMcwyEWOlp/xzJLcQR2AAlqbzWl
	 1VWjKTwZp6mUYvXl8oCuxOOjW6Th0A5631VizTPrLvkSZ71a3CYBDMiBsiV0WtSDIYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914158;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K190N7rTvC1VW0Do2YXNLPefuNumcq+89LLNjYng4yM=;
	b=hm9UkN7gSGRfRY6At6gqSthhkmb4hTMBtfd4BQsneJucttaDMkA1Lds5I6kjENj6Uujh
	 7pABphSiMzKd+wJGRkUnPo/bY6eNLkPaW4+PDBu2dgD4nLEgHGOWkYojXi1ixFvJZ90ss
	 KEo1Wn6G/itEIIJMCT2ToXsEw1bmi47KZ4RlKW/Ah5Cpdh/RPYH3LfuB7DuqVwtrOHoSp
	 uFpuaQrMlmnD0UA1rAMvv7PLrk8yiJyVNA5yJJ/TfXaxmW8vZaafoTNe0YK3OvAolgOS9
	 hB4NIYxqv3wBAFqgLEV+FUzZr7d6EUf54Fml8EshP/TSUm1vwm8K++vISppCd2vqQJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RkIKWx9+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F36DF606A685;
	Thu, 10 Dec 2026 14:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RkIKWx9+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FDFC1F00936;
	Thu, 10 Dec 2026 14:49:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914157;
	bh=K190N7rTvC1VW0Do2YXNLPefuNumcq+89LLNjYng4yM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RkIKWx9+lUVI5JURp8rmonsbMC60ez8MbiaARbcc+lEqRJHc++EeIpSLMoRsXJn1k
	 2A3wJOy0QIRxXot1qMXVqIGCG9Kgw/CEZg3j6wQaqIBAslwLEHjZhB6jmW2V3nSc+5
	 QYw/EZkxFH8GVHe1XIrenlvW08kW75Zv75pDFyj8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.12 141/592] nvmet: fix the CSTS state iteration in debugfs
Date: Thu, 10 Dec 2026 14:33:32 +0100
Message-ID: <20261210134036.035520631@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit ba1fef1c8d050bf4252dcf55ad830e9cfbccfa22 upstream.

nvmet_ctrl_state_show() uses the size of a sparse name array as a
bit count.  Its last index is NVME_CSTS_PP (BIT(5)), so the loop has
33 iterations and evaluates BIT(32).  This exceeds the width of an
unsigned long on 32-bit systems.  With GCC on x86 this can make a
normal ready status print "ready|ready".

Iterate over the 32 bits of csts instead.  Check the name array bounds
before indexing it and print unknown bits as unsigned values.  The
out-of-bounds lookup requires a reserved status bit; the current target
code does not set those bits.

Fixes: 107a23185d99 ("objtool, nvmet: Fix out-of-bounds stack access in nvmet_ctrl_state_show()")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/debugfs.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/target/debugfs.c b/drivers/nvme/target/debugfs.c
index e85fe1d4c9f8..905a08c63669 100644
--- a/drivers/nvme/target/debugfs.c
+++ b/drivers/nvme/target/debugfs.c
@@ -78,18 +78,19 @@ static int nvmet_ctrl_state_show(struct seq_file *m, void *p)
 	bool sep = false;
 	int i;
 
-	for (i = 0; i < ARRAY_SIZE(csts_state_names); i++) {
-		int state = BIT(i);
+	for (i = 0; i < BITS_PER_TYPE(u32); i++) {
+		u32 state = BIT(i);
 
 		if (!(ctrl->csts & state))
 			continue;
 		if (sep)
 			seq_puts(m, "|");
 		sep = true;
-		if (csts_state_names[state])
+		if (state < ARRAY_SIZE(csts_state_names) &&
+		    csts_state_names[state])
 			seq_puts(m, csts_state_names[state]);
 		else
-			seq_printf(m, "%d", state);
+			seq_printf(m, "%u", state);
 	}
 	if (sep)
 		seq_printf(m, "\n");
-- 
2.56.1



