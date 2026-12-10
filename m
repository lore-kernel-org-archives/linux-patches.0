Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913974;
	b=FlX8LUlVVuXIjwE75jO2ZN7pK1za+3Eh7wBodgiUZYkzUswJdia5do8O4dmztxnq2Icc
	 9PJcQdzkV0C/igAw7UcrQ1+2Qvhwt8sq/ST7XsC91AFYYxixAnp5M+AHkPzZfcW5Xiilp
	 /5grCGg1v4LCdKEZRmh5YMfeN5gmFMHUFQL3iJS6B9g/uXe9dBYCjzlQfx/ggS5fHFbd8
	 lFlfBDWcAUMqTGKJq7NtVnF2HitdekDzJRoAuau8Tp9dI6rrrH+VRVj2ETnGBpWN/aGNX
	 arCXKOr9zM4HnpwWlyzG4maQRPCyk7fV09VDKZTTwjKPxgrxiUHLnc66kl2TYYcHw4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913974;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iHXAGpbT0T9JY6fRyCY2+OFGAbkQvDSG3hCW4droZ+I=;
	b=rvLy7VY6I3PuoOhliNsX6XQ4ahziEXo9KXo/gOJLLg7idNYmO+MXpi1VZV44EgnKeggU
	 YFGM448nUYhkruD02mRHQj4pVR+YnE2SoECx1wIZyjo3i7DOEgjstLF9vTZwSm+lXdJHm
	 eHOxuA0qPkVyKiunxL80qjYFCdDOUUsqkI2LIRPYsJDTDeVDQf3mm9ueuSvy2jAsPv/vh
	 4E0WsGuDlH5vMffNdahoPnJEtavi4eRNgxUIDB8xvrDL+MKs9ip74hInw4lJtREXrAGuS
	 d/sA4jjsl7vvZJh4TjDbfiIyinu5Z8Dhh8856VfcTjLoNM7V1n/11E+wIlHpfliQsEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Xdl6/45m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D52D606A31A;
	Thu, 10 Dec 2026 14:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xdl6/45m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 682ED1F00936;
	Thu, 10 Dec 2026 14:46:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913974;
	bh=iHXAGpbT0T9JY6fRyCY2+OFGAbkQvDSG3hCW4droZ+I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xdl6/45msjkw9kPpfeEn66Eoy4j3xjK+cIDV9aPoxIa4sigFY9aW4pLm6xM6PZPwh
	 JVcmqpH9jaARzFVQMhnfp41njJ24d9SNqzl1EcV2GkS94kwap/vxZlmahE3vddAtM7
	 rS5/GHIgwneypuGCqO+D2baMyn3lS+CAq+iqbJDQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Teodorescu <fane@google.com>,
	Marc Zyngier <maz@kernel.org>,
	Damiano Melotti <melotti@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 064/592] irqchip/gic-v4: Contain VMAPTI vINTID to the expected boundaries
Date: Thu, 10 Dec 2026 14:32:15 +0100
Message-ID: <20261210134034.008055494@linuxfoundation.org>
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

From: Marc Zyngier <maz@kernel.org>

commit 6ddf1c750857c66c25bf1e7d13b29bcfd06634f5 upstream.

Do not blindly trust the vINTID field coming from KVM, and reject
anything that is out of the boundaries that the hardware ITS is
configured to support. These LPIs can still be injected as purely
virtual interrupt.

Fixes: d011e4e654d7f ("irqchip/gic-v3-its: Add VLPI map/unmap operations")
Reported-by: Stefan Teodorescu <fane@google.com>
Cc: stable@vger.kernel.org
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Damiano Melotti <melotti@google.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/irqchip/irq-gic-v3-its.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index a14ce3c422b7e..06c57aaa40cd6 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -1925,7 +1925,8 @@ static int its_vlpi_map(struct irq_data *d, struct its_cmd_info *info)
 	struct its_device *its_dev = irq_data_get_irq_chip_data(d);
 	u32 event = its_get_event_id(d);
 
-	if (!info->map)
+	if (!info->map || info->map->vintid < 8192 ||
+	    info->map->vintid >= BIT_ULL(LPI_NRBITS))
 		return -EINVAL;
 
 	if (!its_dev->event_map.vm) {
-- 
2.53.0



