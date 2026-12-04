Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389496;
	b=yHFwEPx5rtbJhvwEN4s82QJOcRiNXEteZ7F5j8PCy/UuCva9mlLU1UmmN9T6yFDu60Ef
	 Ttqi50cizinDcuJyGDLGxolJ+KKw9LkfYfiG9hObLuthQch3036XsPSCYjf3AMXi425kc
	 9nj4DIRuFPrYP5eeKUqF77jucDdpjWsUr6yBuwwof+KfbfPAaWRRV5bWSW5mp2J1sgDdt
	 D3PcmGgp4NhErsrLqhcq/KSbWLRL8Ff4smM69AoIruDGvnhFecFiSSrl6iqob9Bj2wjS/
	 SPiRKcuOHo42uT6A2VQTfueXyg0f8Q7iGU0XLn1y+Guek5HkRvNExN8JlZpbUUbBuhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qReseVsgmiVrCS90YLilX7ooY+2ANXbKCEY4K06jRDY=;
	b=ieLpPfiCmNGQGBRrWToMikoXlvguFjnRHFLuQZlt5TGO0oeJZNDKAh/UZ5EIbfMbtvNl
	 +VCrg1ofQ+NlLDtOKxsUy0KSWZuAO2V6VY7LZTKYyCxD4MhtE2Kc4TwPpEDXvoC9c+yBs
	 REJUlI3wuWCMB1rzHZZXJ0YqcTZMJGitW0mqH/MTsF/wXs3cj9h7uG34Y1DQL1q7Pl1Hu
	 0T88gPBypH8UlIn5i8iPu/kiDzkwnIcD7d/dnT0wWLpBVvxkO1G95ta0e2JbYQUpNW7r/
	 Di7x8B55iLor/aVqCmC5ECxchkKMhXIgQjSWbWXzDA2hlstyB7qpoiMuclg7gP6uayQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Klwb9Qwb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB1E606A322;
	Fri,  4 Dec 2026 13:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Klwb9Qwb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E80131F000C2;
	Fri,  4 Dec 2026 13:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389496;
	bh=qReseVsgmiVrCS90YLilX7ooY+2ANXbKCEY4K06jRDY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Klwb9Qwbs8YR0eOvGgO9uwsqV8Pz69u3elPwSYPXqmDg9ndzdZM3YeuZTTknaWRhq
	 50vg5UMWhNS7A6xGdfKx6BE0uWCpt1gX2Px01pS7JWPR+Q3INZiDaIRlUK4bbSma95
	 x2MiFyfUclqUJOpX+lSWkQSdAMvy+3e1TINZnekA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.1 1012/1059] nvmet: zns: return the namespace lookup error for Identify
Date: Fri,  4 Dec 2026 19:09:03 +0900
Message-ID: <20261204100710.195578133@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit 687f3014afcd5826fa3d8f40b445f647b5a379b6 upstream.

nvmet_execute_identify_ns_zns() jumps to done when nvmet_req_find_ns()
fails, and that label overwrites status with a successful copy of the
zeroed identify data.  An Identify with CNS 05h and CSI 02h for a
missing NSID therefore completes with SUCCESS and zeroed data instead
of Invalid Namespace.

Return the lookup error instead.

Fixes: aaf2e048af27 ("nvmet: add ZBD over ZNS backend support")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/zns.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/drivers/nvme/target/zns.c
+++ b/drivers/nvme/target/zns.c
@@ -116,7 +116,7 @@ void nvmet_execute_identify_cns_cs_ns(st
 
 	status = nvmet_req_find_ns(req);
 	if (status)
-		goto done;
+		goto out;
 
 	if (nvmet_ns_revalidate(req->ns)) {
 		mutex_lock(&req->ns->subsys->lock);
@@ -148,7 +148,6 @@ void nvmet_execute_identify_cns_cs_ns(st
 		mar--;
 	id_zns->mar = cpu_to_le32(mar);
 
-done:
 	status = nvmet_copy_to_sgl(req, 0, id_zns, sizeof(*id_zns));
 out:
 	kfree(id_zns);


