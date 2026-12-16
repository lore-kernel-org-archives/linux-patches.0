Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443352;
	b=cEceswJjaU0e5uysI0EsOGI0jMQ29u0flwdrzIGJilgg8YznoMdygk3KKC9BesLR8MJi
	 DvwfEA0AEUZ9xzQu3tSTanZef6vjL6sU6HJZue2ncGwKL3XtbIeKnGq/CXTswT+urgRlS
	 LRoBrw97pMqnUv1Fc11/wHHVghomHtlRyIF5aKXo5Q2EY1GNRMR1PhBXmrvZvpHnZIKE6
	 nQaqwDZMF4fdsZZMz+MCSZR0+aigbecrB2CxR5bYe7Yo/qJ6xRPiv5dXu9I8t4vSQ9P2+
	 uHz2feYRL+BwQdIZEgPM1brZFPhGLQwuxfw1BGTeVrZpX0WHW2tQrbXdMC9lRDclrAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443352;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nE72P99KBHXh259pJWTVXGGGXxwGd0HyWFKfMD6XtBY=;
	b=5QxsBkiwy9Sm9gGqU2yhJZ8Z1+544OFLMxCrPt+h3sNKKM9pqd8tB+VVRkDSYrzxBfgI
	 YLfaUJEsBsOUZRqVleIqWYYVcc4VjdwQjqS2L/7MnaAxYwTwDIas0O9T1g+5RVwqHmMLS
	 /G4nSWdsQLbbvBxG648OQ4ear/Bl2qNt255Re2seN57LNA59qL3/CXJNzyMqacx3F2xSt
	 rEpEsHGf9RHVcrk2ByDPDwjBUSJOLtngKS6F30JvYb264Umg35FPVpHiJpnTeaVBeYvNe
	 LRnhbfBb71rGt5z8B9af8uCnTt7n41zuDUpz+Ciopo92gF6Otc0rFG44kBmYJlQzEww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hwJ6+W4S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE19F606A321;
	Wed, 16 Dec 2026 17:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hwJ6+W4S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 089781F00936;
	Wed, 16 Dec 2026 17:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443352;
	bh=nE72P99KBHXh259pJWTVXGGGXxwGd0HyWFKfMD6XtBY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hwJ6+W4SwX9Q7BDKkN/npgqF3Dvs3TYzGgB29BRR9LoQgxgPOdh1xgxKCTAt76dK4
	 KTom5S1NoXma6Hh/ZCIsGWXPTqh3iVgKgk0LLC7pDk65RhfrIisny/5Ee7v3CnIXAu
	 vMQjxPzjqbt1zaEYmKCpzg1P29UhAHwGxwjJhu3Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.6 354/631] pinctrl: qcom: fix a use-after-free bug in system shutdown path
Date: Wed, 16 Dec 2026 15:48:50 +0100
Message-ID: <20261216145303.500815953@linuxfoundation.org>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

commit 6c940958950e5df52831fb8c78a045d426b09f1b upstream.

msm_pinctrl_probe() allocates the pctrl structure via devm_kzalloc() and
unconditionally populates the global variables poweroff_pctrl and
pm_power_off.

If msm_pinctrl_probe() subsequently fails, devres resources - including
the memory allocated for pctrl - are automatically freed. However, the
global pointers are never cleared, resulting in a use-after-free during
kernel_power_off().

Schedule a devres action clearing the global pointers that runs before
the pctrl memory is freed.

Cc: stable@vger.kernel.org
Closes: https://sashiko.dev/#/bug/linux-0c3a18a4-3de8-489b-abc9-e9e3a8641ed2
Fixes: ad64498762dd ("pinctrl: qcom: Hook pm_power_down for shutdown support")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20261105-pinctrl-qcom-uaf-v1-1-c9cbc0a93161@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pinctrl/qcom/pinctrl-msm.c |   15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

--- a/drivers/pinctrl/qcom/pinctrl-msm.c
+++ b/drivers/pinctrl/qcom/pinctrl-msm.c
@@ -1462,9 +1462,15 @@ static void msm_ps_hold_poweroff(void)
 	msm_ps_hold_restart(&data);
 }
 
+static void msm_pinctrl_clear_poweroff(void *data)
+{
+	poweroff_pctrl = NULL;
+	pm_power_off = NULL;
+}
+
 static void msm_pinctrl_setup_pm_reset(struct msm_pinctrl *pctrl)
 {
-	int i;
+	int i, ret;
 	const struct pinfunction *func = pctrl->soc->functions;
 
 	for (i = 0; i < pctrl->soc->nfunctions; i++)
@@ -1478,6 +1484,13 @@ static void msm_pinctrl_setup_pm_reset(s
 					"failed to setup restart handler.\n");
 			poweroff_pctrl = pctrl;
 			pm_power_off = msm_ps_hold_poweroff;
+
+			ret = devm_add_action_or_reset(pctrl->dev,
+					msm_pinctrl_clear_poweroff, NULL);
+			if (ret)
+				dev_err(pctrl->dev,
+					"Failed to register the poweroff cleanup action.\n");
+
 			break;
 		}
 }


