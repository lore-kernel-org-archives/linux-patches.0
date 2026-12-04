Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384082;
	b=XpqVNcH9yMAxNZKXH3VD2skl6vW9SWB2FeO6jEy7fcI/Erst4SWWaeVh4tgD6a7NT0Fd
	 WobmIriheh4TJ4gvMcUhTiCqEWHQPCxFInKOHKwCOl5zDidHHPfFA0G7OhOVw8Vc2RFre
	 U+58Dbwj9EWmNABDe+pjJ+kMmf101zWHrEziYmzqFzth1tVT3pEMwDSeA3Cv0KuF/UMxf
	 0Faor6G7cUlGrOWish7DX3wY5ymDgCl+cf/KoUrNFC1kT5BY+xiC4TKDWMO8hgve0LYu9
	 8hVbEz6S8MJD8zwiemTUn273Co/Aifh2SLVKAPVGQzcbSqykNai05sVuVdBmvPjh4wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384082;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jk5o3DK9EJmOZJ+cY2AG1xyxIOHBIRszo/6DF77q1qw=;
	b=rTXPwocwD+SAn+ezV4o4xOv0xJFw9OWorsKUhL8ezrSZOzN78/6/Fd1Y4JTeWQpFclP0
	 SioAHQnF71Z9IFPIlGgqU4UyVQkw/N+BzORnwMXMRB2aI5+fCNE6dBfmMonn7gzMCae6m
	 cvwq7nQXCnRIEsBKwRZJGYmUk9vF3dCYQEz/p6YBIV7Q1kuGC8ViEnsY4eb0D6ka1qgmP
	 DFKtpfD7H0K7IAHR90GP6aEkobpnYnBRiHsKRWkCTXLpYZjZCLyyPwj9rL8Jmra7SpgTz
	 xQdZCMLWVTY48aM3/AUDUfxuNH+WUKfIcge+y5MemmKO2pTKrauRzVdRrJQDE+3RMQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x7QK82ro;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5090606A322;
	Fri,  4 Dec 2026 11:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x7QK82ro
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B6F11F000C2;
	Fri,  4 Dec 2026 11:34:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384082;
	bh=Jk5o3DK9EJmOZJ+cY2AG1xyxIOHBIRszo/6DF77q1qw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=x7QK82roB2EDLv9NWw3nga0ENJ3epMwnkHeWEkGX/jtp2APKZtVRtVaf90yq9R418
	 xanTiOASVHxTNbTYJDFGiQqnCf0zchCApRe53CvUphORISmm3XYWdzalbSPcZA7bjw
	 kU8GQXu2njHQMlgCwYJCJIjid7LK0SRzenJmAqP0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.12 487/555] scsi: target: Fix NULL pointer dereference in core_alua_do_port_transition()
Date: Fri,  4 Dec 2026 19:08:50 +0900
Message-ID: <20261204100627.652454459@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
@@ -1072,8 +1072,15 @@ int core_alua_do_port_transition(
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


