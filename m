Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914728;
	b=mFh9J5B+fK+r0HCVVTtcrvtW9jQs6UKrKS5eSW7qa2gGQngOBOSPBD/Ayw/Fpfz2aaVF
	 7vymLwNM+N1BPt2pW9eOoLJ8MpLTpPsN8LDzSACLt+6P+byB1ETJJsA20CpcuMLKKNsqt
	 4v40V141F4eoAgCVH/Vt3uYQUZsrSLTwy/THXeAKMsDWqO6G+A29DVaiB/0Zh3qABg2so
	 Ka/27j378lSXqwKmIr3mNeuQjLtKmxpgplmMdXpxAx6TMeYd10Bddn8kykb+xP4WS03oI
	 BfaJDtLfl9ZeP/KDOxsw5PLULc3aw2/lfS08CEKXAbNkif+j4r41ogBYJH4N9eFYlVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914728;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SRFa8uSklvJPXXIOvrtgWLvRT7QgA1DzRCBNaB93nTA=;
	b=PUPLc/rttgvB7jFJ1h4ZlDd/FnjXxa6Lk1b3xJkTmXUSPUAux2jjhFxHNVlpUmr1Uz22
	 dqG/373p/xcAqTCzlAj0oaoBBn/FGQPYgtd+96iB1flWPjLJvlo2xxqYxATehA+bB928d
	 KORlpxAvztsV6lDSrXwY6PpgRHO8/h+5Ufue/Rg+V13h5L5o4+yro5MfgAib2ttPXSGu/
	 Y1NRN3rrtLdx3WFlndd6uy4OPsEPs34BSSlj8Z1gDbmcaMFWdj8v/ME1jBWYcQPGBSfbx
	 WDmgyABABOEZhSi4hSRjtsVxLLG+jZMdIlQCz5o2navN1g5UO6gkNMhc8whxgDnI6ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KNPRC0i8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F893606A689;
	Thu, 10 Dec 2026 14:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KNPRC0i8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 497471F00AC9;
	Thu, 10 Dec 2026 14:58:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914727;
	bh=SRFa8uSklvJPXXIOvrtgWLvRT7QgA1DzRCBNaB93nTA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KNPRC0i8yYOl6t2CGPCqC/IAC8DJSlOE52YQ8nkZCGxRI9pIUp7vDB/oX3CmDP4w9
	 j8St6uG2fCn3AmC5R4YkXb3ZxpNi2Q5gmhOFirSRuIwifOU0g2nRD58Xq7O+tG2p2H
	 jazXt7HcOw35uqLoNCxeonHuT24VWVntd2ODYjws=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 371/592] gpiolib: fix fast-path cancellation in gpiod_get_array()
Date: Thu, 10 Dec 2026 14:37:22 +0100
Message-ID: <20261210134041.752187515@linuxfoundation.org>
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

From: Dmitry Torokhov <dmitry.torokhov@gmail.com>

[ Upstream commit 51c85306270972f672737dc5e28332e2b41b26f1 ]

In gpiod_get_array(), when a pin on the same chip is not in hardware
order and the preceding pins form a contiguous block, the fast path is
cancelled by setting array_info to NULL. However, descs->info was
already populated with the array_info pointer during the first
iteration, leaving descs->info pointing to the aborted array_info.
Consequently, subsequent array operations still use the fast path with
remaining bits set in the masks and wrong hardware pin numbers.

Clear descs->info alongside array_info when cancelling the fast path so
callers do not erroneously use the aborted array_info.

Fixes: c4c958aa64f3 ("gpiolib: Fix array members of same chip processed separately")
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://patch.msgid.link/20261105-b4-gpiolib-free-v3-2-bb47ad58642d@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 6bc0cfd5b3538..1f154968a1de2 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -4881,6 +4881,7 @@ struct gpio_descs *__must_check gpiod_get_array(struct device *dev,
 			 * hardware number is different from its array index.
 			 */
 			if (bitmap_full(array_info->get_mask, i)) {
+				descs->info = NULL;
 				array_info = NULL;
 			} else {
 				__clear_bit(i, array_info->get_mask);
-- 
2.53.0



