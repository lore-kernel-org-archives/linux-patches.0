Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389504;
	b=I2pfpOWmze1+/KMyyYJMbsgm8hKolfmaXkpEisWpiMSo2A+NEvI0j406R8BBOYxpgaCj
	 WfEMdUnANl7l2QirofL3U0N07vdtjkpEcP9DQXt6fhQvglxhf/CwDDQigcTr8l/bYJQ7H
	 k+Co6C6+5XvZRCyYDCyxa/k4y/21G3gQzZzhZlZF7UPNcM7AgiGmIvnjIgUojhlMyq53b
	 W+h+EzxpDirZW9GOfWKHOnkSD/iqkEIe0O1M3p9ASLOZLeZjDG3X61156CdBIDWD5JSPV
	 l2/F4YiMe/9QSyxdFu0sxshmFU+nLKAsNmcClZXo59TkZrWnkhZSCOLFggGB1NRvE1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4TIdW+aicGZnAiecyjVQxjBekonlETooqEuNMcdjnlk=;
	b=1nNHDpcN//qVkMwTYqJimx0O5FYKOjewwxGl2FSQD0wDJTZu39UJEtDczf7BRgFs7GQb
	 JVMPBYwvLa0R4wDGh0nKjeaQgp76XqsPuunxD1Bi+k3oOv5PsCxJPIXXwhwIN7ZXCVtPf
	 GYgttzi/lhN6Tr0k6XhsY2Z1/K3bMdLy034WsBhETwGnWYqoQ6FhEz9A6Wns+YJqqkDTx
	 YMb8lHMpPJhP9WHwlgCxGDbdQ7wzAnKODE0XAtDOjlFfjjlDOWkndh6EcXWa2emGvQF0L
	 zKxPU7sop/OBfLx5mZX9FdA3NGGGjoF+nixHwZF+WiMfjIVB1H27aYHws9A2YeBtkxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d4lzz+t0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C71D606A32C;
	Fri,  4 Dec 2026 13:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d4lzz+t0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F3931F000CE;
	Fri,  4 Dec 2026 13:05:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389503;
	bh=4TIdW+aicGZnAiecyjVQxjBekonlETooqEuNMcdjnlk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d4lzz+t0QS58ILr0jBsEXX6F7zQxji0EwGfSwd3QARdBSULZzoeBwaPVW2bXJmxmF
	 3pQwzj5UezIU7l5jFYHreHJRzXCkogohFg8NM5wxJ6N2VZeD4cWiLvNqrOalJmPnb4
	 /Ub5qRz7OblIkaw3GoLhJvVOVTsnNw48s69TjgSI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.1 1014/1059] scsi: target: Fix NULL pointer dereference in core_alua_do_port_transition()
Date: Fri,  4 Dec 2026 19:09:05 +0900
Message-ID: <20261204100710.244687389@linuxfoundation.org>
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

commit c0bb6614132c64205a3c40c32dc1494c1bfeffe1 upstream.

core_alua_do_port_transition() assumes that the device has an ALUA LU group
member and that the member is associated with an LU group. Neither is
guaranteed: internal-use HBAs never allocate dev_alua_lu_gp_mem, and the
association with an LU group is dropped when "NULL" is written to the
device's alua_lu_gp attribute.

The configfs path can reach the second case. After clearing the LU group
association, writing the implicit ALUA access state of a target port group
calls core_alua_do_port_transition(), which dereferences the NULL lu_gp in
atomic_inc(&lu_gp->lu_gp_ref_cnt).

Return -ENODEV when the device has no LU group association instead.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261026195133237y2UxJLoV1FK6aD1zrFbIU@zte.com.cn
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/target/target_core_alua.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/drivers/target/target_core_alua.c
+++ b/drivers/target/target_core_alua.c
@@ -1073,8 +1073,15 @@ int core_alua_do_port_transition(
 		return -EINVAL;
 
 	local_lu_gp_mem = l_dev->dev_alua_lu_gp_mem;
+	if (!local_lu_gp_mem)
+		return -ENODEV;
+
 	spin_lock(&local_lu_gp_mem->lu_gp_mem_lock);
 	lu_gp = local_lu_gp_mem->lu_gp;
+	if (!lu_gp) {
+		spin_unlock(&local_lu_gp_mem->lu_gp_mem_lock);
+		return -ENODEV;
+	}
 	atomic_inc(&lu_gp->lu_gp_ref_cnt);
 	spin_unlock(&local_lu_gp_mem->lu_gp_mem_lock);
 	/*


