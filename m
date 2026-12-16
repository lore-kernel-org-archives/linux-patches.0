Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435154;
	b=VBlgJ10PcyLXsM52/I+dXXdzvGN67zdC3FQLjIwpxWza8qoImPU673ui8RoW5X1MHPBI
	 4/VS9wUTo3gHB+GQNzZm+xOlZGNyiUF8YXPXQF1vnYmK5hA+KS3FBRXDSKhNuStyD1X6U
	 ZMavDkaLyKqJZasY5kJ9ID8veG54HCkExIL63o+VmmbaqS1hnLpjRQQaCF6mDYYm9zzlw
	 u5WXIs3YXjRpXbn0BfrjS4rZCPJW+2x8fmMZpwf1htWdlQMdyq+XGzjLLNKtWQoRwdRep
	 IXjNdxB6TqKYpD3xsqgMJF5iRwH3AEVTzsypXtBbzm6BY+iV0kiJdiaqZD0QOkmox6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bmsC6K9Qie9wRTcjxuU2d53Es6xNjDsHwwwdBGgvJTs=;
	b=qY0HPDN0zmzX82CBJAlppgnp414oxRoZqzcOAw6vLmVsaHrgcF4M58+lKNLDe91Bhm0k
	 ILVGVpEdTLoOa4IsoQhA7hL68ytXENCgflJn1pKVT3tyWfTk2t+y2xJcqTqqF3bAFr4Qb
	 8UlCZpBdsE7J87q25DJBLkqO4FBUN6mPAhTzVB+y4K8BycBwqahET60Ks+wvUU/zQAahX
	 ZjhzcPeyAoWwWzfFr+baBd0OqkiEK9285zxpJ2GevGPj1TBz0FHdy/tl4GcXYXgbXsDbX
	 TaqT4kqX69OdLQEJ8lpgzq7Gg8ZHzKaS6nMVj4F1+VzRP+/3Awf9QhhfUEkgOQUewcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kqHu6o0q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA03606A320;
	Wed, 16 Dec 2026 15:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kqHu6o0q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED2F11F01565;
	Wed, 16 Dec 2026 15:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435154;
	bh=bmsC6K9Qie9wRTcjxuU2d53Es6xNjDsHwwwdBGgvJTs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kqHu6o0qriQdETW01EMRPMVwMj5410062wgcZdCFvQ2wDPReF3IDPRGlz6b0leZfm
	 5ZE0CzSu98y+ubCZl3zySB4/+8u6NeJPjXs3ysHtGTnP/Hj4ukY+MI5eK25yQFecTA
	 Sav4clT3cj3a6a0/9MEmh0ST35PS+Ef2QENhNSGM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 0599/1124] pinctrl: qcom: fix a use-after-free bug in system shutdown path
Date: Wed, 16 Dec 2026 15:45:40 +0100
Message-ID: <20261216145357.618299863@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1549,9 +1549,15 @@ static void msm_ps_hold_poweroff(void)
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
@@ -1565,6 +1571,13 @@ static void msm_pinctrl_setup_pm_reset(s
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


