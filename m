Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912530;
	b=2KvW7Kf6MO0AaCxm2OcD2Lr+dXW2cSHfX4L2OhcrEjytLTXNwKUq2XopLyv921Y7/iF4
	 ynsBj9fv2RhkOK6Bsr6SM30PXhiPWPt/NQkWKnxgoZvwTMVc1Er/1CiO7p6dendLQR5xi
	 lmqoENuAOh/qQJkKyoEvvlR1/VvTKvEJD1Bpwa/6KO7sL5w2BFAKX+QzmVnzOtR7azJ3y
	 V5Bw+zp2X2zGuu8z7kpGRYKC0IkXSKJVbjSsEOmitHoCJ1MHo69f8ra+G72O0mb+7EdLe
	 AzmXdUKgw+yRZfUqbVgfK31jXdolJOmZM/eZO4cwRcbXRVxWSuwlnJXu75Y4BdHP0rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912530;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vp19amPrTcpGq+PQXxw9+Ue3XCaq7tj8jue91b+P5Uk=;
	b=QSdof21XNpgsVN1PaO1Khcn//n/XVll57Bpg7ty/LC42uyYpwBtkMnyLCjbVGfzr0V6i
	 vwKAjdYDZVRa/AgbVm5WJDNxXJ6f45Rw8q5IIIugpXbvoGOJS5kNvlGzUm4DkJul9p8Hc
	 Y3wlhnGoJro8jd4qW2oDjkf2esbx15YBcyy3UVfAqlJWHU7QIVR8sC6eBhOLVYRlw6l4K
	 n5QZAFegKI5RrCW+6hXCriFRmDjEvbZVR3vbYN3z1i85pOVSWe7d3uiCQ5ESNeCb0YqM8
	 iOplTsdMbJ94Y7IF0emB1tIt8PEAv9VqSJvLOrEYfbRtl3mBpeSZ60He0nkVcZ5IqyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sZH+i+my;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A3E606A330;
	Thu, 10 Dec 2026 14:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sZH+i+my
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7D231F0092B;
	Thu, 10 Dec 2026 14:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912530;
	bh=Vp19amPrTcpGq+PQXxw9+Ue3XCaq7tj8jue91b+P5Uk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sZH+i+myc/QbVMsBifoW9AQLvvTjFg1X0hQ24IB3K1l2+acMwmXZjSPQrVPgVaaD8
	 uh9CNXTld4nklpas8eYixgqLqnh8wq1zx+THSzWqe9NXr3LY1xzD/cc5UkcqIuEHmt
	 nCz6lszyUockpV0XroR/M/RdowDZtktDSOGZHVAA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 307/588] nvme-hwmon: clamp threshold input before Kelvin conversion
Date: Thu, 10 Dec 2026 14:36:19 +0100
Message-ID: <20261210134039.923521382@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 89a1a1043d63b..4c8319c3dcf44 100644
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



