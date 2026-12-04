Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382722;
	b=24fB+Dy89xBppbwxsUUsqLDsa4zcyVLNpXRS4VLbuaNvIKpSHSsrHdbqgA+lqVapn9IK
	 qjmM7KjGkVBnMNPmJuqsW4WzXNJ6uHjLRNxBVqP1vScIKX4PSIZi0HEYL9OjCuvjhwfqk
	 x7sevfIZa7hOH5IircuA2wcvvyvvpJcm0qfidjUEwfGyGNhjQYjyt9gUV37+tV2BhtKVu
	 rnguT5urGo6gWsrfxGApQnuwkqo5sxsWfU6jIiiT6/QW7sHWScd3Zy85cqnBBn/P5EIw/
	 lvUGOBEsakgdPyWtUc3nOBNUr/KQbhNlyomNdB7FxrejfhawbSwln2daYgVpfXU71RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382722;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R8OriYYC8K8thvTjSR/JGGNAsRumJ0DUtIwkRfsI4rY=;
	b=TfECN4KJswJKxW4Me98odP+UFzRe2Ph4y8eZ2XNoMyVM8GNCetei5AG1SRy1FcKdHrNz
	 2aBMq4dFJ3BsI2+Snfdv6MFP0bTFtuQSGMhA98iEjr84+iBEnaNhrR5E8cqYRxrjFaspn
	 MDRwBLRngONTtHXqPru9WSz6z0Ikpj4gTSr1gDDp3p+2d4kb7CRi946ebkYR7PYmfttNU
	 LLuMVgwDYa8IYpEt/TiMWby9qUVHkBbGgriGALG9xS0CJpYPu4DrW6W/cOh1kxHtVUfHR
	 eeQV/HqoCnAM15/ioIpgIrpD0zu8lqVFm6ZDq1cC1GAcBH7LMpeQK0ki44cTaLypI1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IQZqLCKP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2411D606A33D;
	Fri,  4 Dec 2026 11:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IQZqLCKP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADF941F0092C;
	Fri,  4 Dec 2026 11:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382722;
	bh=R8OriYYC8K8thvTjSR/JGGNAsRumJ0DUtIwkRfsI4rY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IQZqLCKPRkvRZ/Ep7VKm395QiO6JE1hPbQ280wK6MzYT6IskUuo6PGbrO5YIGJzDq
	 JRzFV1V8VW2yVyBRsFXFWyQDyWTJC2hEXaNc7tQv6U1yOjOmg4ZQz0d1j9S1qV4P+v
	 pgPuWzs1ArZtBHZ51PtHXLYwTjaiqKBt0QkwYfgE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.18 575/703] scsi: target: Fix NULL pointer dereference in core_alua_do_port_transition()
Date: Fri,  4 Dec 2026 19:07:54 +0900
Message-ID: <20261204100643.057175285@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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


