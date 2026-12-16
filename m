Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444139;
	b=1bSaxDXzovXCZDa0U1QYSGnVRbOpl7bdELyjCkFdsiZl8OqW9OPOcDi/u1dfgKGukbUw
	 it9H0eLYglGgx1mBVlKXBlOdMEjV8G8LjGqBTbK0fM33eNKGyFSrDyfVJ/K0Fo0Dc6x3d
	 b0BVhjzZtNfpJn4bNmkETVPmFJEcMEozt+kyHv4eh6KmyzFp6rR7uRWmYVeioRJJT6v4B
	 oVmneDm6ySdaDSkvNsJDasrNOgU1fI79BG68ZjeeIK4EgTFgrGmkaXdfuty+srpc2szHL
	 mAP4mgOkxRhMCCuGFjA3ycm3GIRGpXlEuO4kKhGtqsoEEm06Iimjh4K3uMChJVLg+iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444139;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gZOFun/Halatp4o1EJ4DAjiW/6/QiJgn7xOFMbEfWLM=;
	b=3q2ZM0ijPNXU5WXTvnk6WaTBCb4ETdyJ4EWINw+ll7vWNFYQJQ+qdN/8JdgpH6Xc5WmY
	 4q8Q9TQB+nkV0sIWl2CphVzm0XkF4DDFDpo1pBYhK+gIp/nuL4UWuiSG2nIoUJmqGdqdL
	 n2lwTluEaN7LMTBn3a74fVccVYAm1wVjas5ZWf14gKcNNRRz6/oj26kexY6e4HrzSUp1k
	 UWOvfFHw9P6El/gs0RoylnX+25w2uIOFUVumYYyXs2acB2VryIBUsGuwR+JRuKbvZilcQ
	 6HQgtMTcTHBlG3WQYehlgjUuBi2Y7ttTZ/5GnzJki1abzuH8EKdcv4tecXrHEV6Ekzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pwsCKbVI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7137606A31D;
	Wed, 16 Dec 2026 18:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pwsCKbVI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 000661F00936;
	Wed, 16 Dec 2026 18:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444139;
	bh=gZOFun/Halatp4o1EJ4DAjiW/6/QiJgn7xOFMbEfWLM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pwsCKbVI9is0nX3Z1SEdy5Lydh94C4dnxGcWKYFeOdY4xZFBGdFUW/GvSDJ1Z3VCP
	 1/skp80HJQTvFl8VA5L81UDD26tzCk7WD5dBEFmueLza9zsHQidiiQtV1z5DlVaTuI
	 uZoNk4dvDuE8RndNhKjbdmxQ9gW/aTjJtQIuaxPc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 614/631] pmdomain: renesas: rcar-sysc: Fix CPG/MSTP node reference leak
Date: Wed, 16 Dec 2026 15:53:10 +0100
Message-ID: <20261216145310.585334037@linuxfoundation.org>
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

From: Yuho Choi <oss.patchbox@gmail.com>

commit 81b7efb1926f9a21cac85d906481830b9bb072db upstream.

rcar_sysc_pd_init() checks whether the device tree has a
"renesas,cpg-mstp-clocks" node by storing the result of
of_find_compatible_node() in the bool has_cpg_mstp. The returned node
has its reference count raised, and the reference is lost when the
pointer is converted to a bool. rcar_sysc_pd_init() runs once as an
early initcall, so this leaks a single reference at boot.

Keep the node in a local variable and put it after the check.

Fixes: 1c8c77f52d10 ("soc: renesas: rcar-sysc: Enable Clock Domain for I/O devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/renesas/rcar-sysc.c |    7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

--- a/drivers/pmdomain/renesas/rcar-sysc.c
+++ b/drivers/pmdomain/renesas/rcar-sysc.c
@@ -350,7 +350,7 @@ static int __init rcar_sysc_pd_init(void
 	const struct rcar_sysc_info *info;
 	const struct of_device_id *match;
 	struct rcar_pm_domains *domains;
-	struct device_node *np;
+	struct device_node *np, *cpg_np;
 	void __iomem *base;
 	unsigned int i;
 	int error;
@@ -367,8 +367,9 @@ static int __init rcar_sysc_pd_init(void
 			goto out_put;
 	}
 
-	has_cpg_mstp = of_find_compatible_node(NULL, NULL,
-					       "renesas,cpg-mstp-clocks");
+	cpg_np = of_find_compatible_node(NULL, NULL, "renesas,cpg-mstp-clocks");
+	has_cpg_mstp = cpg_np;
+	of_node_put(cpg_np);
 
 	base = of_iomap(np, 0);
 	if (!base) {


