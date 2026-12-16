Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439548;
	b=23x9GkoSCclBBX7EJqlOwLPmPRGTH+08Sq+bnMPovsuVx8ctSXJwp6XORaDnJ/GAh8kD
	 99srINrHz8QtgCQOM5xmKPEXPnGPyvXIYJge5ZFa8b9h5I5ja+WAPcqMpQMVR8xSXJl+2
	 liG8LK/vcNs7Ci7yDpEN8efuquy+X0dj/zSRvvV2MWE4EaAIWngoZR4So7n9esr+TOJKK
	 62ZkuhB8HNozegN3dkl6seV8hVjmIykosakWplaH+4ahfy6/G3uItGmdpvA07BLbsuKYE
	 GgPNoxp4rIrsMq9/W0WgOPRMhngV4Zgjgb3wjtsK47rWe5Mb1EJ2wM3O143A20IwXSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439548;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7MB2b2pozXU1tHMNzzhk3jEcUpAyDDzhOzB8HW17JmQ=;
	b=oVS3px5Xbb+/ySBZ8oGuB/KFkWx/rJKYIp6pjea4DK3pd3SB++8CvZcvuBNIZA+YGkjz
	 CqsW03IfF37SdkVAgAIVyd0VM1CnwTAwQ3H5kX2zxsO3pL6DCEQaHQWKfkI0qUBTFdkOA
	 5y8dAJE5xT0HRx2+NlT1tFIupsfZHmpMGJ3/XqKkl1eGV/0hogpL3lq5rtzmjNoMAaCGj
	 jf3wfqMCzrjzsSfCsiIMHgUyHKQ0MNcannt//Kld2Kl1rF+eehxRr1AvFl6OD+Qs1fk0e
	 LuXdYFEE87gln9bpfhbMyHnNYGbCBROmsAuSPQSzyQpv5mvf4yTEfBMm9/MtN3gB7wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FBhcSWZ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7419606A31D;
	Wed, 16 Dec 2026 16:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FBhcSWZ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECFDB1F00936;
	Wed, 16 Dec 2026 16:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439548;
	bh=7MB2b2pozXU1tHMNzzhk3jEcUpAyDDzhOzB8HW17JmQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FBhcSWZ7ZMPYXiW4kgLy7UvkbdF+RErbnkN8rCT8ZRn14IcBA1o1ukHIFvPv0zw0H
	 Z33OfYR+VjbxJ+VDGQx/fxKRji788dWE1np69e5lQ0hQ7Fy3/557OzPe1DdGlCuuHm
	 RhcnzN2db+wggUUV+dgt1SeyaRCNkkHI+O+HK0io=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Sousa <contato@igorsousa.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.18 736/986] Input: atkbd - skip deactivate for Lenovo IdeaPad Slim 3 15IWC11 (83WA)
Date: Wed, 16 Dec 2026 15:49:55 +0100
Message-ID: <20261216145346.558485758@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Igor Sousa <contato@igorsousa.com>

commit b4700c019394f0fbd37cf638fd1a945de1e97d14 upstream.

The Lenovo IdeaPad Slim 3 15IWC11 (DMI code 83WA) requires skipping
keyboard deactivation in atkbd, similar to the existing "83RR" variant,
otherwise the internal keyboard won't work unless the
i8042.dumbkbd=1 option is passed.

Added a DMI quirk for the "83WA" variant using atkbd_deactivate_fixup.
Tested on the hardware without i8042.dumbkbd=1.
Fixes typing and keyboard LEDs even after suspend/resume.

Cc: stable@vger.kernel.org
Signed-off-by: Igor Sousa <contato@igorsousa.com>
Link: https://patch.msgid.link/20261118013902.10467-1-contato@igorsousa.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/keyboard/atkbd.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/drivers/input/keyboard/atkbd.c
+++ b/drivers/input/keyboard/atkbd.c
@@ -1976,6 +1976,14 @@ static const struct dmi_system_id atkbd_
 		.callback = atkbd_deactivate_fixup,
 	},
 	{
+		/* Lenovo IdeaPad Slim 3 15IWC11 (83WA) */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "83WA"),
+		},
+		.callback = atkbd_deactivate_fixup,
+	},
+	{
 		/* Xiaomi Book Pro 14 (TM2424) */
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "XIAOMI"),


