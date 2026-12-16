Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438901;
	b=0W86pEpGn2NFYj7gCbqQpKWonprFLk78QKqDoVEWLOEVzLu4Koj8ResAmcazlyYEYFuI
	 bo7hQunjpvN55cQG8qMqQg2EWg4e2I+yAjrC6foU2mn2C313nNboKWhC9bkJaz9QeEsRz
	 3ogDwC87Wbhyoqb2sz0g5tnL/aDMtUIt71gbYXGE3OhZoB/WCRdKlEnTlR5kGNRWiR/CZ
	 DMrZTONFhOzlxFgrwM8UUGvyPr7KISBJyTAINkawwSCuTGQW3RkeX6m2PR9eJHzo5xnL3
	 ylDC9dka42r4F+5ibhAg+qYila32Wbx39dHdDFErW0EUUNraESrH2LWpXzHRdJJqG9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438901;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=odyupep9PCC0PC6KAzoAcT0x6qzHqktttJi/ZqrV/Ic=;
	b=N4UMI9l6i/0kJJerK9YZ4WCtyC+eaS3r0woNhz6DTauXe+uUCnyzkDfq75QWN0oqamGB
	 QN3MyswLPCIS7b+fBW2rQNumxbquQR92R6AdaIdb5KZaQcqSR6TCaQdhhbgxItPspUTsd
	 ZWtuOgJtN+nLHcIDGTHI52YatLarDuARmTMel6BSLb+QQCQWfmyvy1VIMwEHKF0In+aYj
	 42WJHRiCf4OfjoRoU3dsr+RXDYKkwRfPqBN9hrMXwZhnK5L9qtIOkAwFs5dKFxi/iH1TH
	 xSlH0KlTKS1ejs+COppH9uDNUX6vQsI0q4xPXwBO1wYneIGZJ9e8YXNTkJ7aQRN/vkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0swzS7e+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1651606A333;
	Wed, 16 Dec 2026 16:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0swzS7e+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 028B11F01567;
	Wed, 16 Dec 2026 16:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438901;
	bh=odyupep9PCC0PC6KAzoAcT0x6qzHqktttJi/ZqrV/Ic=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0swzS7e+gFHkvPp4tvDdHiVB8LSwlB24GVsFPx0UmKTC0mU2CB7dXDUxYNQYXUp+N
	 E3ILo0lH0k6bnLyyR+pPYH/DScvRaPWzMkTGGAbeFeXz7oCwuZhOwxTNAhjC5aztji
	 8bsDYAWzGaEYwxQEj2YBQLjkBTZvpwc7m4zE8lpE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 506/986] pinctrl: qcom: fix a use-after-free bug in system shutdown path
Date: Wed, 16 Dec 2026 15:46:05 +0100
Message-ID: <20261216145341.135932356@linuxfoundation.org>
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
@@ -1486,9 +1486,15 @@ static void msm_ps_hold_poweroff(void)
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
@@ -1502,6 +1508,13 @@ static void msm_pinctrl_setup_pm_reset(s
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


