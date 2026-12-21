Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868676;
	b=08DSCpCjmq41pUJhFI6i8Q20Rlr8k4Ca+MHbTR58dQF1NCqxHnmTiJiIRkEKJGyF6+Wx
	 DbRqykM2NgCxXUOCOzvmmCFGHoiGyyyt/iYr71cODe6dov8vZaOo5iuYCaOVXTSUejB8k
	 so9RMbdQ0CWfAWuY5cDT9LKJq34fNOM0jBsgPedoXhTuawHR6tJqRyOb5qLQJhzoKhkNH
	 ZDXLv/1uBvRe9VN8pf+7BhDXPB4syM5ncJamstrQzU5wImRWqCjjyjNvFacZKVoL53Ql+
	 f/uA3M4gwZVT9BMMkPnduqMqwKMDbU5k/YUr/fYKA+335LSkN7GhVmNo9n/D6Uspt2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868676;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DSEZC2bkqYX4x39JVxLSPdZhzspPe15/lf6DERJLI4Y=;
	b=lmqNoBt2aaCP2Iorv2wSriGOZ1bbDUlyXK3vNZ11sJ4W4J3Ift5H9qDtvbCkpT1XsSIc
	 kctMu3XrQd+d/FiDocubFvMDVov/t2Wr50+3JWwenSfW2pdtt+PT2lqRjiv7DjfIIn7He
	 drXA9b1Y1j0U3RjxwsQA/fNEgv9rHBvVz7ITUbYjp92YzSgB2E6qndqeiFsMjPxRRtsnn
	 6NMjCUfKz8gUGX1CBh9sEcyT135UgfJJgmyEruJXqmfcPe7R/fVOJwrFOUkWfcF3KOAS+
	 QXW94eReRWOdW7G+834O7zo8PQy0e24jdYs2mA2/2LKXyMEVFP5Bmyt0z/6kOygH0ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wNfIjyU8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD9D606A31A;
	Mon, 21 Dec 2026 15:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wNfIjyU8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD1141F000D9;
	Mon, 21 Dec 2026 15:57:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868676;
	bh=DSEZC2bkqYX4x39JVxLSPdZhzspPe15/lf6DERJLI4Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wNfIjyU8/jt2uQ0ngJ702sX7xJ3NCThzeLlv5vY1ke0clJwxs46BQEZLBrp8TXFfJ
	 ppyC91JClhHWHZ9J0njh3q4hlmvGP9LkY1MzraiPn3xCPWrzafofY/cL9WwFw1LRgA
	 EV4PyhiPSvsTDQMtI11RC2JeJDELGg8nxT1ESyOs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Hilliard <james.hilliard1@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 093/359] nvmem: retain the provider node until device release
Date: Mon, 21 Dec 2026 16:49:53 +0100
Message-ID: <20261221155108.215668256@linuxfoundation.org>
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

From: James Hilliard <james.hilliard1@gmail.com>

[ Upstream commit 9ac1ad9f9554c88ddfddb29f268387a4314575f9 ]

An NVMEM device can outlive its provider after unregister. Take a
reference to the configured OF node, or reuse the provider device's node
when none is specified. Drop the reference in the device release path
so the node remains valid for the lifetime of the NVMEM device.

Fixes: 1333a6779501 ("nvmem: core: allow specifying of_node")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232657.537736-4-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ sashal: Adjusted context for the original location of nvmem_release() without SRCU or NVMEM cell cleanup. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvmem/core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index c9592f6989e33..489dd3947cf56 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -542,6 +542,7 @@ static void nvmem_release(struct device *dev)
 	ida_free(&nvmem_ida, nvmem->id);
 	gpiod_put(nvmem->wp_gpio);
 	kfree(nvmem->ops);
+	of_node_put(nvmem->dev.of_node);
 	kfree(nvmem);
 }
 
@@ -952,9 +953,9 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 	nvmem->keepout = config->keepout;
 	nvmem->nkeepout = config->nkeepout;
 	if (config->of_node)
-		nvmem->dev.of_node = config->of_node;
+		nvmem->dev.of_node = of_node_get(config->of_node);
 	else
-		nvmem->dev.of_node = config->dev->of_node;
+		device_set_of_node_from_dev(&nvmem->dev, config->dev);
 
 	switch (config->id) {
 	case NVMEM_DEVID_NONE:
-- 
2.53.0



