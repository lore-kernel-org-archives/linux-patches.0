Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917337;
	b=MdbAzN/9gi6J8qXHyHPYIu6rovwrlRstCMAitGjvKPScxNDv5TNjeTZQYq9JOlNVYNdk
	 A2rcIvLvymB4Paslhf9zqsloREIHDp2TfHuVwLRBKPTmQtF8VKfBIL5QVJhSAzps0TURF
	 1oUIBfkNc3qCbZZ1B1p5eDlV/p4kEskR6QXBFi6rixFrOBzouHCn8g6YekPhhsh4x3+ml
	 FIk9F8IEQ8RkpeekI5w3SVqtHHc5y+SDuitEigu7dhm9gUjPtN12WoB5pbesCXTAeZkr8
	 mAWckxTaw3DyG416d4mghgnuK/BQ0jKlT3SHWet9Hz5zF4MSgw9mfKCTkMzjZvGd7IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917337;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xtm8kNbaJs9Q5+D8quE4EKdRjxLCWiR+BJVf6DIRzbg=;
	b=akLxZQTZTLW0WL8TfQyld2PKCFqhJ2nzupV/1DHgNqy3q9p+MXhpCmu6VHoP/shI7oVp
	 IGTN6xW6oZCrz99WnW3UR0v7mnIU7RFNRdmLDrP/peSukgG1RkXvlRIDYQ7CPwIat8g4n
	 yLHpVJrLuWOLqQad7T08h5OOS4lgm6EaOH0ykkrmWegb6Z+JoRO0fPTwpb5Aq7HRFV3Ml
	 97DVMDU5vvkU5UZ7LqxhL3UPMDcongJpJh8MFAF9M0jqsUMscMcMGA57DD/HyZeJyx7p0
	 t7VMBPvoqsc9PSUYKZlwwHoE3JQpibI183lOnAYEOA6trwpE/PWfInow5R2jZIGNubw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ArbmZLeR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF114606A31A;
	Thu, 10 Dec 2026 15:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ArbmZLeR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09DD51F00A04;
	Thu, 10 Dec 2026 15:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917337;
	bh=Xtm8kNbaJs9Q5+D8quE4EKdRjxLCWiR+BJVf6DIRzbg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ArbmZLeRaeVSfhuczr7kOajJP6S0NDJhcWdcHY1Y3QuwcKDjArq7eP5T9VpiiyBiV
	 bzNOb/O7LttUpvHRKT61HoxlBCWGVIM4D2j5jtiQtnMWkrzJQ8f+p10kNb2PW3kNkr
	 oQegZQITsx1/rvUo446BesFvQKVDoaKQVHSW4UOU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 195/443] nvme-hwmon: clamp threshold input before Kelvin conversion
Date: Thu, 10 Dec 2026 14:36:38 +0100
Message-ID: <20261210134025.307023229@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 316f3e4ca7cc6..cbaaa61c9164f 100644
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



