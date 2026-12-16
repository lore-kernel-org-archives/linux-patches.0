Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442895;
	b=H8IuO3ueC8FxvCW3s/fkMDZi4/B+YTA7Mu6zKckp1eUyYzeMun+nC5DOhfOj81Y7hm3n
	 g3Vd65LSlqYjtu4HqrK/flH1EJamYyUNS/yW8VvIolg3VjvxyZI+CdSOwrXQjNuukea5Z
	 PZ7xOg0WPa6w4QRavIOR/qnNRCMBcEIiveTLxtawZ71hjSvHqCepYxyZLPuyNEm0kNmvq
	 zxsPViQHQy7o0MZOvxiIPZC0uvBxtEDJjcaAupvtuCWmh5etIkcTI9qFFfR+oM5QrIpQx
	 RwZuPY/Vw/b2CIOCVq42ZN6Fof65ZaYnDHG6uvizrtCK4DebOnIG372ow6Oe4xaomxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442895;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SI5DZnB35HiH7TxiL98OUwQ6IXa3MEL3aj8Wzm4GbFc=;
	b=IfAOJPhy8KQ9bkrDRCsFwY8WHmFsdyKVWlYJ4lAIqRiL4DSb64HcbaX5ZNwmN18ZdA29
	 i0r1XKng40IXFH/66aufEv5dtxD34dielYdDvxC2PaPq5y8ru5SDLeIHTGqe0967CtNup
	 9lHwsq7jFqLR3tJUUvjQpK6bJ3yzVpVCfeDNFeBmpX5te1beVvSDAe8dLuoQMCs3f9dvQ
	 YxlIq5csIil8ZZNhsXabyc47ZAhLUtpkRrDAZpADAkhxic+IMGYCA0Bl9guGUDNUuzlwn
	 s7MQXRwztGLOtPBBkGX9WK8S5MANLEChpzUBOYHbr1NxBdlDaztmsIZhUi7qSBnj4PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GMUD6SFC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6050606A338;
	Wed, 16 Dec 2026 17:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GMUD6SFC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AC371F01565;
	Wed, 16 Dec 2026 17:41:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442895;
	bh=SI5DZnB35HiH7TxiL98OUwQ6IXa3MEL3aj8Wzm4GbFc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GMUD6SFCqgc91gQGzMpDeT0NV3bjhq7is8OOI3o0881ggDom4bsEdwW7bJ4G2XB6N
	 diidYthAyvBgWv47aR82eg4b5WS8QBRNroDRn5Mnv+qgsjW8GREWLXx8kEcasydRrt
	 EiEbHf9T91N030jY3cEptQa3l+4menycXFhD7NAs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jacob Moroni <jmoroni@google.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 161/631] RDMA/mlx4: Fix stale umem and MTT state after rereg_mr failures
Date: Wed, 16 Dec 2026 15:45:37 +0100
Message-ID: <20261216145258.416920218@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Jacob Moroni <jmoroni@google.com>

[ Upstream commit a7ff66ebcb81abf65967513cc51788e5bdb32a92 ]

During rereg_mr, the umem is released in various failure cases
but mmr->umem was left pointing to a freed umem, so it could end
up getting double-freed when the MR is finally deregistered, or
cause a UAF in ib_umem_check_rereg() if another rereg_mr attempt
is made.

Fix this by setting mmr->umem to NULL after ib_umem_release().

Additionally, when mlx4_mr_rereg_mem_write() fails, mtt.order is
left set but with an invalid offset, so during dereg,
mlx4_mtt_cleanup() ends up freeing an MTT range that was never
allocated. Fix this by resetting mtt.order to -1 in that path.

Fixes: 9376932d0c26 ("IB/mlx4_ib: Add support for user MR re-registration")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
Link: https://patch.msgid.link/20261029132740.1169950-1-jmoroni@google.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/hw/mlx4/mr.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/infiniband/hw/mlx4/mr.c b/drivers/infiniband/hw/mlx4/mr.c
index 1f2f924b5c30e..c8db4365269ae 100644
--- a/drivers/infiniband/hw/mlx4/mr.c
+++ b/drivers/infiniband/hw/mlx4/mr.c
@@ -526,6 +526,8 @@ struct ib_mr *mlx4_ib_rereg_user_mr(struct ib_mr *mr, int flags, u64 start,
 					      *pmpt_entry);
 		if (err) {
 			ib_umem_release(mmr->umem);
+			mmr->mmr.mtt.order = -1;
+			mmr->umem = NULL;
 			goto release_mpt_entry;
 		}
 		mmr->mmr.iova       = virt_addr;
@@ -535,6 +537,7 @@ struct ib_mr *mlx4_ib_rereg_user_mr(struct ib_mr *mr, int flags, u64 start,
 		if (err) {
 			mlx4_mr_rereg_mem_cleanup(dev->dev, &mmr->mmr);
 			ib_umem_release(mmr->umem);
+			mmr->umem = NULL;
 			goto release_mpt_entry;
 		}
 	}
-- 
2.53.0



