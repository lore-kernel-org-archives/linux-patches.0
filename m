Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383950;
	b=Xhu7iCjzR8VnLaWHJ9qc5P3HgJDkPPdpsxzTkIFyONGibKO8ps1GPJFetqAZJsafzm6y
	 OJ1VH29cUDrwhLRHpgWHkibuIlgoSHx8LU/HPdgjeyLb1Ykh/v/ujEhrwG2RJVB6hEXbR
	 WroAafYsH0Z/3fWDPQvbrNIEpmPETsI9iWnjqJ2PGLlk9QCTEacRTHbNpnV1cRl5K/o3W
	 8cq/xCi6lMQBWIZtRN91dCPBn1FczogQ/ByKJvW1z64Agu0vzlfK5GYqOSYR7O6NMkgiz
	 oSGVisxNxkXirC0NgUrHUG+4kCM+25/iAZJYKcK6TLzBe3tM1zJO5wToWOCgrL966NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383950;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3O7AijdNpD8ULcibRmwTmgqc+8enm8alchA/TujxCMw=;
	b=xtlJynq7Y4TmIFKzwAUbPURZ0W/wMmZaLZvaRX6eI8i/QSXAIgAEiJw2NIPuwAENgBUl
	 85tZvdODOpZgwDNo4MjKPG4qmkhDvkC3A71E1UfC33cM2ZEHdtiq+ZOzG34WHgMAhZopr
	 nPVAHWi0UFvyKmUe06uLhmP8sKuhPt45tvqm33W6cAitB0aDnOedO9hm9vtwMOpniZiXn
	 C56UMdluv/NnsO+3vlu3AVDhI9q5jcvGoYKcFLj5xpFCScW3gq1vq7RUr7rTsRS+B+Fdc
	 E4MqRhO/XbEOrq2+qRkKIRuj/OSV1hflso0OdgZosiajTKuFFRG1XomNk5wt3Ls451A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n16rt90+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD27E606A32C;
	Fri,  4 Dec 2026 11:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n16rt90+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 400311F00A05;
	Fri,  4 Dec 2026 11:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383950;
	bh=3O7AijdNpD8ULcibRmwTmgqc+8enm8alchA/TujxCMw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n16rt90+eWZ+8NYchttMBJraLeGLvuQJ+dyyXAfCuT+cCk1reEqX7V1LcfZIAYryY
	 Hs3xB4OFNhrn+tfT0lFUlznuQsItCy2r66xi++6/kE82FrORVHparbo14v1XJzK1fP
	 XTJfdKzWxUNdVavpuUyj7MFumlan2zoyjNcgP8pM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiale Yao <yaojiale02@163.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH 6.12 434/555] powerpc/eeh: NUL-terminate force recovery input
Date: Fri,  4 Dec 2026 19:07:57 +0900
Message-ID: <20261204100626.135675105@linuxfoundation.org>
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

From: Jiale Yao <yaojiale02@163.com>

commit f294ebd827e7a2b831b1eef4aaf437f07b2c235e upstream.

eeh_force_recover_write() can fill its entire stack buffer from userspace
and then pass the unterminated data to strncmp() and sscanf(). This can
make the string helpers read beyond the buffer.

Reserve the last byte and initialize the buffer so every accepted input is
NUL-terminated. Propagate copy errors before parsing as well.

Fixes: 954bd99435b8 ("powerpc/eeh: Add eeh_force_recover to debugfs")
Cc: stable@vger.kernel.org
Signed-off-by: Jiale Yao <yaojiale02@163.com>
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Signed-off-by: Madhavan Srinivasan <maddy@linux.ibm.com>
Link: https://patch.msgid.link/20261029052948.2525048-1-yaojiale02@163.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/powerpc/kernel/eeh.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/arch/powerpc/kernel/eeh.c
+++ b/arch/powerpc/kernel/eeh.c
@@ -1734,10 +1734,12 @@ static ssize_t eeh_force_recover_write(s
 	struct pci_controller *hose;
 	uint32_t phbid, pe_no;
 	struct eeh_pe *pe;
-	char buf[20];
+	char buf[20] = {};
 	int ret;
 
-	ret = simple_write_to_buffer(buf, sizeof(buf), ppos, user_buf, count);
+	ret = simple_write_to_buffer(buf, sizeof(buf) - 1, ppos, user_buf, count);
+	if (ret < 0)
+		return ret;
 	if (!ret)
 		return -EFAULT;
 


