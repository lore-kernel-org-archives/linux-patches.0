Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916032;
	b=3B8kd0yaxE9z3vSUa7iJwv+fwpBYFj64OQUuF1snXP9pfAiPVWA8pBo3MRvah2k/B/BV
	 KGzBtLdlwCPKukIN/57hUtneisEP9Wne427Ve6w7TkHZGAdlNF7yQqalLumPPuPNmI+l6
	 1axSQvR7sx8+1ElhN32A1/vV5QcetMqvwscL4Q0Q1w34jvFXLbxsqHDlhTvYYnyhJkkML
	 6xqcbP0AQvRejSuhIA06qfpDlwmOxNDbRMCrLPAaBcbDtPyp538r2P76QdLbdiRw6+CWZ
	 lP0mejJIRnIR/O+d11PTJqCIKUo/uGU3YpQj834BFcegjud9cfhF6wwn27hGGoS2EWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916032;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/8eeJxpO+6uswkpsfUB/ohvlH92O5s/VxnHNB8p86Sg=;
	b=ZFnB90E/KuaSe4W8hz0RL37mEUBuSOpoZwvq7SPMjsAw8dHnNK8S1FVhCIU5rWwp1kc5
	 aRl+tL81K3gYg6AvzJg7fJJvzBX1NbmSTWAlX8MsWKWveAjQeVKZaH9+zq7klD3+zD1EI
	 78DSd3dbdHVEr+fDzXLQrsG+kE8QYwwxdxaR6fGeAHtVUfZ58gasYdMtD8Gd1lZ6qUCfY
	 s7W/P3P9WlQIFQWazYIqEe4YtCD/VUuYFnLeFk/3LhC1mZKoRyJmQsoR4ht+IEfc5Qvt8
	 siaQ6voSM3a4Bdw/b5FgGn9U1kzZ71RFNTaE6yJOF+R9/VjqWcWmZEI4UwrBhvQt10Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UJ2nH1u+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE516606A329;
	Thu, 10 Dec 2026 15:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UJ2nH1u+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F4D71F0092B;
	Thu, 10 Dec 2026 15:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916032;
	bh=/8eeJxpO+6uswkpsfUB/ohvlH92O5s/VxnHNB8p86Sg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UJ2nH1u++G2/B4fRhnGht5prXNZSdsKAik0B2kTL59yG1febwS8sJtKeZc1O/Lv8j
	 S6thxb52vvQOHG3aYXkPBxX4QSI7vR2B0gmLqLe43u9DzFI9nTFY2pDUeh0xBcIbkA
	 wjWowiZKXUg9GOMkFA6XRbwlnIInysQxOkWguZis=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 238/502] nvme-hwmon: clamp threshold input before Kelvin conversion
Date: Thu, 10 Dec 2026 14:36:26 +0100
Message-ID: <20261210134029.525529447@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Andrew Stellman <astellman@stellman-greene.com>

[ Upstream commit d647c9807cc0b0d3ae6fc4258ee473bb326603a7 ]

nvme_set_temp_thresh() calls millicelsius_to_kelvin() before clamping
the value. From reading the code, an input close to LONG_MAX
overflows in that conversion, so the clamp then programs 0 K instead
of the maximum.

Clamp the millidegree input before converting it.

Fixes: 52deba0f02a9 ("nvme: hwmon: provide temperature min and max values for each sensor")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/hwmon.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/hwmon.c b/drivers/nvme/host/hwmon.c
index 8df73a0b3980c..d624385607558 100644
--- a/drivers/nvme/host/hwmon.c
+++ b/drivers/nvme/host/hwmon.c
@@ -43,6 +43,8 @@ static int nvme_set_temp_thresh(struct nvme_ctrl *ctrl, int sensor, bool under,
 	unsigned int threshold = sensor << NVME_TEMP_THRESH_SELECT_SHIFT;
 	int ret;
 
+	temp = clamp_val(temp, ABSOLUTE_ZERO_MILLICELSIUS,
+			 kelvin_to_millicelsius(NVME_TEMP_THRESH_MASK));
 	temp = millicelsius_to_kelvin(temp);
 	threshold |= clamp_val(temp, 0, NVME_TEMP_THRESH_MASK);
 
-- 
2.53.0



