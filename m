Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869089;
	b=Ej419R6ISCTDyVrSEUpVVjJOIHSUTaaO1PTN3mcxdGxhLnv5AfUC8KOr31+RqViyO3NY
	 rQ0+dR0ehAMlughK1B8I7d16aeZOQgAn8fdfzL2oR4pWJzepQ3F4uNmMtHbCQ7Y3v1mqr
	 zl77mjJmrAtXYGzgZrEnEVgqbcANlIOhxR05EBDugsXIDmXSBhRlQ+RXq6w7Kf9O5kN8q
	 eIhkFvMF96MVShlArGaJXHntfyXNW/0b2+fodTc8Br7J/HR1ZrfpKS5lXG/xGTKgwp/qv
	 bFJFgkUkNzOxg81HFZGtCXrKkSRiEtaTN+fRtozDwcd6fCPjGzT4BBV5mS3LSnm7H3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869089;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vcppQin1FymBGG87q1QeJGcdMvYQqb8n3ZWY6Yrqauo=;
	b=YnbEwibp6/BHFRchitpwhaPig2KZ8vTLEx8Az/MnQm/2au5PyTooYY96VkD/g8sJ+Ls5
	 hHf/c+WPcKqukMAHqH3omQaT+yAMn4z+IpzXZbSL6TXwlyNWbJesb3Te4u6JpK1iK0sVg
	 /Yype2G48ZW7PLIPy3JWJkhTFIyUE5dwAw0nLEotjd+IZKPgQiqTL4bXV7YMr8DfxjVN7
	 LWBpG91O4BbeVK4ax2egyLyn/gh2eX20pipNb58RTffv3ZGylyl3T7fhZ+lS+19LIoAle
	 gIGNKYD9ToY2kbibWOOivmZJFwu9cawg4hc29yuwm1pZzb8louT6zD3zS/EcWuudRwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U5itdDsi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11EBA606A31A;
	Mon, 21 Dec 2026 16:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U5itdDsi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7481A1F000D9;
	Mon, 21 Dec 2026 16:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869088;
	bh=vcppQin1FymBGG87q1QeJGcdMvYQqb8n3ZWY6Yrqauo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U5itdDsiSBmHhiqvFQBnWkVvSY0AN9RGoXvRvabw6ELwb8+6BGeNxxCmP9N5dQ4JP
	 nuDwLVX0UTdWxVshQElsd1m/4hhtPIou/hybpVZOj4rN7tchXO+JB3zrBq7NNEnPWg
	 y296Kklj24prvT6946SRu9AkCRCfNx2EQ9gBrv+Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 256/359] nvdimm: virtio_pmem: reset the device if nvdimm_bus_register() fails
Date: Mon, 21 Dec 2026 16:52:36 +0100
Message-ID: <20261221155111.997873114@linuxfoundation.org>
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

From: Yuho Choi <oss.patchbox@gmail.com>

[ Upstream commit 4d74498026f88e542cee8d8f95d6dacd8815e03c ]

init_vq() enables the request queue on the device. If
nvdimm_bus_register() then fails, probe deletes the queue without
resetting the device, so the queue stays enabled and the next probe of
the device fails in setup_vq() with -ENOENT. Reset the device before
deleting the queue, as the later error path and remove() do.

Fixes: 6e84200c0a29 ("virtio-pmem: Add virtio pmem driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261203050747.1683432-2-oss.patchbox@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvdimm/virtio_pmem.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/nvdimm/virtio_pmem.c b/drivers/nvdimm/virtio_pmem.c
index 7ee3fb1779f73..4a1c033e0540e 100644
--- a/drivers/nvdimm/virtio_pmem.c
+++ b/drivers/nvdimm/virtio_pmem.c
@@ -117,6 +117,7 @@ static int virtio_pmem_probe(struct virtio_device *vdev)
 	if (!vpmem->nvdimm_bus) {
 		dev_err(&vdev->dev, "failed to register device with nvdimm_bus\n");
 		err = -ENXIO;
+		virtio_reset_device(vdev);
 		goto out_vq;
 	}
 
-- 
2.53.0



