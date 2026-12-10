Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911794;
	b=euFqM+ZtcUohyQHraMc0h7hxNDwNhbMDrRDYADfyH/A0/YnfWSlvd0jR4FC510iK68Dq
	 xIDzJVeG6s30qujNqLM65rLwn4LhZEPn6y7lCLCIGA83TJnI4qAOh7zYae53ruZO+WeCV
	 zu1gJLv4sOY4XrBYGSNbaXw/3RB2wuWyioDGW02yepoHnO55ud0q3QmeuM+pRYrvrE2R7
	 Kj/6Yu4XDprTcnXEViidZyJZF4RfxN1Gdyf7WQ3OhQkbfAvDNisoHtSVf+3+V2qp/+/5O
	 yuwilIyPKi0ysBAaz571dVG6NW6lTxKWuZK6tx9kdo8ZmvvF1eu9M3VXDpiNiJrZLmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911794;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JJO9b5rUACu52dk1etDD3c7PgZTeD+IZIrneP3N+Qos=;
	b=BkTCMkBfQwGatGH8IAFyzzup/uRza1D9OsLKLUMZ/spsXwZ23zmqOlLJZ41byeuvPx1E
	 VGyIfskF82hCHEAYwNVcM7k+LGPkeQjDUlpZD5eg8yTQKfcGVjok1dBV3CgU4sPnFyC2+
	 GNnoga4x8/GIDGTaP8EHkOhOGAIfKa8AxgU8TUElF4WeoYvGSVNpqKA2BAARn3YWR7NBb
	 ULxbbH6ToYqi8EJyC797axDlj8iCWPPEin1w50rutP/ChIvGKEotdVYLTp/cBDe+bcCk9
	 YSL9SHMiXdQo3jYOPBB+454p2dby9DaT1EglQHVSWE5WSsnjcBxLzwMeKdeJRXTxq+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=InYyIw3b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C0F606A31D;
	Thu, 10 Dec 2026 14:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=InYyIw3b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C48431F0092B;
	Thu, 10 Dec 2026 14:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911794;
	bh=JJO9b5rUACu52dk1etDD3c7PgZTeD+IZIrneP3N+Qos=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=InYyIw3bYKoKbaW0J4hwtqHb73ns3wok92PeygB1ndM0VsP3nm9hKaGin42Al9nTC
	 jiH55LKeLWFYNBZ7enPsDdIB/r8ABQ6Q/4dKSSfGJNk7psMO6h9QErujqAj4uOjKfm
	 omMhXn3oLza1YGUv9294aUm7N+WbJu4fe8UkXsX8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.18 085/588] nvmet: zero the reservation report tail beyond NUMD
Date: Thu, 10 Dec 2026 14:32:37 +0100
Message-ID: <20261210134034.267455096@linuxfoundation.org>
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

From: Guixin Liu <kanie@linux.alibaba.com>

commit 781066b4224d6fab8523720e0689b224c54d3887 upstream.

The reservation report handler allocates a buffer of 4 * (NUMD + 1)
bytes and copies it to the command SGL, but the data is sent back to
the host using the SGL length, which is independent of NUMD. When the
host supplies a buffer larger than NUMD, the tail beyond the copied
data is returned uninitialised, leaking kernel heap contents to a
fabric host.

Zero the SGL tail beyond the transferred data, as the discovery log
page handler already does.

Fixes: 5a47c2080a73 ("nvmet: support reservation feature")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/pr.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/nvme/target/pr.c
+++ b/drivers/nvme/target/pr.c
@@ -900,6 +900,9 @@ static void nvmet_execute_pr_report(stru
 
 	put_unaligned_le16(num_ctrls, data->regctl);
 	status = nvmet_copy_to_sgl(req, 0, data, num_bytes);
+	if (!status && req->transfer_len > num_bytes)
+		status = nvmet_zero_sgl(req, num_bytes,
+					req->transfer_len - num_bytes);
 	kfree(data);
 out:
 	nvmet_req_complete(req, status);


