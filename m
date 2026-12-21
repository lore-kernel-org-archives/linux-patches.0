Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868571;
	b=fjy3HL0gp/A3xUogOmE0PJy0WkLpebDgGiPTGyKA/4XHx2LA942qbkUOF4QjLVYYvDKN
	 Iq5/XTLG+dR0aFpVsT3X9TVZlM+vcAxhEkIl703rno14fsWqFmUTzwVWkt/sV3yaaFym4
	 TmxEcmUtwuBeFS00TfF/OBlhd3D88bxZZ3wOqd8njSW7zGYfB60PpI2oIWk9b5BvYh3cG
	 7V2hImzGhA2csKURAaCl/lzbizubJNz8puM9k7i1gKI8+T4EO6b5FTvsq7dk/3ZjHn98O
	 NQ/nEcTY3+4CBsGghnas+heWaIdwW0eY+GMEUHQiD9rHY1MZ4eY6Rc0DO65i2vB88Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868571;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sl/9SKUXr7H4HYrow8RELi6LpE4pFOl9tD7+RpSlhrE=;
	b=0WXOaQokPRNDX3LXMxsLvbjNx2/fxmDJ4pPoKqj+hPH/J4vkgDFpTj3dlYt2VTy3I9b2
	 hdEkY/KVYulRWwTn9M73AfamLjCqPjfJ7peEwOjDQRT6YG6WZJl/wzTeCqXGfeIIn7R21
	 oJsuDjBubzarJc2n+vih61/PdVFddNCb+QDgV0u/iGo5+1jEFZGuVxIdlFjxojaULuR9b
	 HGfPFxUOuA+CWRWmg3HGV+IEU2trtQZ21C09roILsbRZ2d/RFX/w40L0/7XL7mu9fHVuT
	 j99ZwTDf9mKGsBf8zZwifdZtNddefUJ7ipNrC9vNo5LfsVvADhnFGlB59auN4A2i8YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K16ZMrey;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C33606A31A;
	Mon, 21 Dec 2026 15:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K16ZMrey
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC58A1F000D9;
	Mon, 21 Dec 2026 15:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868571;
	bh=sl/9SKUXr7H4HYrow8RELi6LpE4pFOl9tD7+RpSlhrE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K16ZMreyc0D/lEHo6YF6PXV4EWkCqyj4dEfXCH6+P4ibVlDchKoPiWmo/jAIzR0nI
	 z44LpFMTObHKi9LBWRan3FqEKsC3wf6Y3Xvsynsw/XOcLVLMiex374N3DZJLILhCrF
	 GwSNdO0DTijNN/7vuJ50LIe3L4/+ijJwfSZBBbYw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Minase Ray <nemu1.2500.o.o@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 050/359] hwmon: (max6639) Fix NULL pointer dereference in suspend/resume
Date: Mon, 21 Dec 2026 16:49:10 +0100
Message-ID: <20261221155107.174933947@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Minase Ray <nemu1.2500.o.o@gmail.com>

commit 4ed2256743af12f2f2912ab38e633c01078889ac upstream.

The suspend and resume callbacks get their data from the driver data of
the I2C client, but the driver never sets it. Registering the hwmon
device only sets the driver data of the hwmon class device. Both
callbacks therefore dereference a NULL pointer.

Set the client data in probe.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message.
The Sashiko AI review had reported the same problem before.

Fixes: 4e2271ea2751 ("hwmon: (max6639) Add regulator support")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20260905134840.424E51F00A3D@smtp.kernel.org
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
Link: https://patch.msgid.link/20261215-hwmon-max6639-suspend-v1-1-a5c282e3a844@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/max6639.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/hwmon/max6639.c
+++ b/drivers/hwmon/max6639.c
@@ -710,6 +710,8 @@ static int max6639_probe(struct i2c_clie
 	if (!data)
 		return -ENOMEM;
 
+	i2c_set_clientdata(client, data);
+
 	data->regmap = devm_regmap_init_i2c(client, &max6639_regmap_config);
 	if (IS_ERR(data->regmap))
 		return dev_err_probe(dev,


