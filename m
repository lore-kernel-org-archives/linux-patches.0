Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386895;
	b=w6RjPXTZ7XjHM407dZ+gezcG24UCpqvgVAsvgTwbU1lCgh4VDM4GlWiJSQ6XP04brLwH
	 +VEYMli5hg8TkWUpa9IdGMVY/Y1vhWVXIV1F4v+tR9Q7CO1cYA6/aNjlTC1KtedraFmzk
	 44xS6YJORzevPQK5PkTJ6alQc+vyR8iVEnM/YedApkgrx0oDcYXoutOXbMcO1g+p66KPi
	 Pm1mE9MWj7ZUEQyZIISPbLrzCy3FL99ImaOi/094syTebdb2Lv4QvsPOCiAbS4RhiJatQ
	 nwgLSBJy2zW+X/wgv2Vczu9AABzd1geyTnFggiAmWGX9sVn3aq8D6hnMiadmhfkCzrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386895;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iL9sTr6zBWaKGmUnil+GsoXQIDQHaltHZKemXOilpWs=;
	b=wGhiu28CoUvxkCTuTVEyPewrEyTmAd11NZz34r10pCbfpE5NNUQQJ4Fxv1sJcrp18I+v
	 EOXgM1V2C+2Ea+CG7aXOyK+PYG4b0vjFJUtEfUBjS/ZYlSZ4wycyP9+XmHjmSjDb+LSbF
	 2DgSqB7OP/9VRid0SDCBjPTEsnmKk+8SJ6rgFEHnlRwpwyO/UG5orZpogvJYoNF9sWp3W
	 ziYE0R4vXbLZuu1XvNB1t4sG6lBf/HVdohPpaSCN3rzLW1zaZEKAvA4+nQhX2fO7jbdkL
	 /yW1dwDAqwERuNdXUda7LhEqbzkesWSEyxwPw6OPOHsE6hmHZFwym5VFr3Vy6ms+XiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jY7ReCN4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29FD6606A322;
	Fri,  4 Dec 2026 12:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jY7ReCN4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22E4E1F00A08;
	Fri,  4 Dec 2026 12:21:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386894;
	bh=iL9sTr6zBWaKGmUnil+GsoXQIDQHaltHZKemXOilpWs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jY7ReCN4GGWZJIb0nrYgHXD0rjitWQl6ey3lvQVmXKPs95dBwsLK+b/7Sf8lK3CHQ
	 1vsYgw7niXfb0NMpDKBLFUKIa2m2i4JWdKqqwfBDcBdZEu5qys1KSthSAchX6NQ0Dg
	 I+II9dS69c/pMPdSvbqKrtrE0rUKJzCxUIuF1ocg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.6 1117/1167] nvmet: zns: return the namespace lookup error for Identify
Date: Fri,  4 Dec 2026 19:09:04 +0900
Message-ID: <20261204100731.282560301@linuxfoundation.org>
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
@@ -116,7 +116,7 @@ void nvmet_execute_identify_ns_zns(struc
 
 	status = nvmet_req_find_ns(req);
 	if (status)
-		goto done;
+		goto out;
 
 	if (nvmet_ns_revalidate(req->ns)) {
 		mutex_lock(&req->ns->subsys->lock);
@@ -148,7 +148,6 @@ void nvmet_execute_identify_ns_zns(struc
 		mar--;
 	id_zns->mar = cpu_to_le32(mar);
 
-done:
 	status = nvmet_copy_to_sgl(req, 0, id_zns, sizeof(*id_zns));
 out:
 	kfree(id_zns);


