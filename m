Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869902;
	b=3ldaEDtoFCUVXE1fP7Bfzqbwhw30pcaFl1lG2GhSH6dt2c0JU1OoOZAah8S9QjwQJWtD
	 p7XS+cqMOg9HDlRUF76lbOlC+baxloA4XBWExAvyBU9AklcL/Fbyp5zk/pxSkqUM66Dzo
	 COfqO7yfEnANys9Dry45lju8WcU7NgFEWG2La196gYcIVEdInNQDSWLbaoIt14WGCRPem
	 ooYK1U0RmuVe5yB9Ec4sRShpTfXU9g3Iprf86euRzs9f1v7+PwBmqs8Npijtd1MVY/DJv
	 7v0J6NHo3U4m+wpibwS95ISh+kUJ6u/JmD+q/YgnjFITZtm3gyZAVdPJ0N3fak2ms6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869902;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XgKfw7u4z8yZqezDFOJ9B1aDPgMU9ztXgXoBPZWcwXY=;
	b=WMD2DALyK5ROcVjePp5NNGp1/dJK76acLJW9UALG6hCNqbjFkWRovW6j3OJG1x1tDIZT
	 3wYrvA1KFDldWX7xr5N/040YzN472W6w82x6Sqx2gO41HJ6zJKhBQ7SDBRgopmKVNfN62
	 PsL2vDYVRvuwVt/tRLPBugVuQYnP48Xb6zNd0lq2IfSkGs06LvEbpWhSbxOzy0PRJlcZ0
	 0nWIsGT6LnbQDCFbvA4gEo8MBCZjjiEvWKao8D42jZKppUiB9Ph6K9xlxdhVqJIq88lje
	 L0zD2mwW6If5PWd73LZzMDDq+Lyt5VwHueSTs/BeRNaDgwDiGGCJJ3G6Tc6Ghfh5h4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q0Hstzzm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 901C5606A31A;
	Mon, 21 Dec 2026 16:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q0Hstzzm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2F01F000D9;
	Mon, 21 Dec 2026 16:18:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869902;
	bh=XgKfw7u4z8yZqezDFOJ9B1aDPgMU9ztXgXoBPZWcwXY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q0HstzzmYWErkmAobvamZ7dlaXNfF0iYqDi9M21Bvxuu1IgJASTXtPjlafs2RxHFu
	 1go+q7ZeFt+7i3EmRI97Vk4hyiV3aVVebkW14YmwuMZwLttgJ/05cmRq1zekk8tQH/
	 A2tK5XTb3GAI0mhljtTwhgCxWKK+fDuKJ+gixoNg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 220/336] nvdimm: virtio_pmem: reset the device if nvdimm_bus_register() fails
Date: Mon, 21 Dec 2026 16:52:41 +0100
Message-ID: <20261221155108.487597788@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
index 9cf822a6c0c38..ea582b7c6e4cb 100644
--- a/drivers/nvdimm/virtio_pmem.c
+++ b/drivers/nvdimm/virtio_pmem.c
@@ -101,6 +101,7 @@ static int virtio_pmem_probe(struct virtio_device *vdev)
 	if (!vpmem->nvdimm_bus) {
 		dev_err(&vdev->dev, "failed to register device with nvdimm_bus\n");
 		err = -ENXIO;
+		virtio_reset_device(vdev);
 		goto out_vq;
 	}
 
-- 
2.53.0



