Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386900;
	b=zApFS1Q6YLHshC82muoLjOXL/AWNnxlKkVkQIj3tP6pLp7hVpado0/5GgBWP/CSPVEj4
	 7vHoDNI2iotfHCt4/EfslZRUsLZRBNhXyBgqNczyG0C1GmkEph9wqqVMsUv1faA9D1gBR
	 3OiKDBG8HAS4z0E8frQ4Udu/3Zd/+cwPyv4TU4i9xYZ+gv3YlkPzyeVZz+eC2tDLIMCwH
	 b0Vz7fY87rz4IPe82EF6LENaRkDQEQbrOQ3B4dnxnjz2fU1eTcmgWny7eKO7C+fhGdqS8
	 Fp07N9jk9AP4TJgymwC8R5NqkiA7qGt9RJuQMh7hnjiNi43raU3JLaSqKKzBzZuAkZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386900;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RwjTsQfdYJDR4/+KSULo0WhhEQgXH8OEnTpMp+dsTV0=;
	b=kQQWiB81wXw9NPnO1p7ifO5aMgRuuwHVnImxRHp4vsJv3FEqrfTT6PbSwrxiSMFxA829
	 OA+cbz5uOVGDYxtUPstERlGbieROqTnlBLoJ6ENSeUm+lIJKmDcB4fupubD1YE1uMCsi8
	 7uT4ievYtSnd3DMOKgtfFkvUMCu0Lg/G9cQ+GC8RkGuzEWRfpojDNCouiCqG2kfzSXixU
	 DsAtYPXxZdUKmhUS8aZbz98CrAUQ5LVEzTxCiBuCL7X/8Iugk9G+m4G19YOGUw9Cd6lvx
	 RcK/xJkviuQow4XlrrYkLBCyTiVnJqhfKiEWluHFPzRSOe92ATaltw9Nt0cQbNMxkQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o7FLwNUo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1AA606A322;
	Fri,  4 Dec 2026 12:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o7FLwNUo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3F8C1F00897;
	Fri,  4 Dec 2026 12:21:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386900;
	bh=RwjTsQfdYJDR4/+KSULo0WhhEQgXH8OEnTpMp+dsTV0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o7FLwNUov/n84ElF29ACX1wT5Pr+nn5LlroJEq/3WfmHzzIdtOEh+fnjwLiWKRzix
	 0or3iYfnsNJdgRn9XDVAduki8kdC0TwoZcN1ZvOBcEjrV0zVaxkdI1/9+LyMTsT2sW
	 yoH5LiXUfo7cftsPdwMELLkZyFw+QQgHP7nt3LNQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.6 1119/1167] scsi: target: Fix NULL pointer dereference in core_alua_do_port_transition()
Date: Fri,  4 Dec 2026 19:09:06 +0900
Message-ID: <20261204100731.334229676@linuxfoundation.org>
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


