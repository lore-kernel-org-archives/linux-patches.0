Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917150;
	b=5r8uKI0EKbLjwxW4R/XffLn9JR016B1gOhpn2Pyh27aQDdM0JfFGFmGtRBxNAVHuYHXz
	 DJAaGve6xXs7S5bRYEYYEMIXM9lRpFSCFuFh577wyPy5fdlTEPz5JuoaV4rb6nYtIIFYc
	 xLoPHE3FZpG81MZ8gmQ1I8TtGTGLcrOFCM2fbzzj+c9oxGD50bGPRJvprApoKszTJLYp4
	 QCNt+5Lfxs9npPQMsY1XdEDmaCot/q9ooSmVKsU063Gh1PRE972qM1bwTUPxO4bQpU+5c
	 r+BuYjyJROql3ZpesQ1v6tkJpICpu109+7hFKao/SYMWL+AWEcjaw9ab25dA40eBeRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917150;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q1PGzVm6S/AWNZTnULuqqGKkDp6r84oMt1hgOaTiAnc=;
	b=I8AtTum/2FT+z62KcavDbD820CruVV65kqmtsZZTSoZSZxtA92yqbmuNiTQZHVkZzHrn
	 gLCzHQmMrZsB5IkopuMZkbakcpYFCp2kRZHvTdXjp1yalVuiQq6EYvYSLn5Vu5/dCAU3Y
	 jRsu8VhmNS6KX1+DUlSZO6RPINZVjkskAeJySJ2wdBM7HouCXK1NQ02Hlq0IR7raMA5P5
	 Xs1voIK9r5yTPdtdE5Y1r7bt5ZUf9oTI8l69YdJVPZ1DTomlVuRJi1EV6VkApOIDSPqyJ
	 yk2B6IsRROLzjKuwvZMlG1udCiDIG+aF/djtmznH93FQKjt44kS+28fq294Pb4MHjdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cuEoTVAU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7FA5606A32F;
	Thu, 10 Dec 2026 15:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cuEoTVAU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 348E81F00A14;
	Thu, 10 Dec 2026 15:39:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917150;
	bh=Q1PGzVm6S/AWNZTnULuqqGKkDp6r84oMt1hgOaTiAnc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cuEoTVAUaFjay6PM7oJH5AkP2cuHvMfAMw1O3oNuu9WMONpTVA5DjQ5PRbgFQr7kd
	 tI8xPY17BqdzEPnEvkXmfGJCSihz4+E6YW/eUf5nGWQyr3osHcK+udwC2wyLG5T0Er
	 fwSY8UVqy7CZwsnojSO9GpJoqkM2vN0/CLaPHKy0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	kevinshq <kevinshq@163.com>,
	Shuai Liu <847807867@qq.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 128/443] mtd: rawnand: samsung: fix pages_per_eraseblock calculation
Date: Thu, 10 Dec 2026 14:35:31 +0100
Message-ID: <20261210134023.439257319@linuxfoundation.org>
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

From: Shuai Liu <847807867@qq.com>

[ Upstream commit 50ac56fbcb843c706265b2bd82db5842e304e190 ]

In samsung_nand_decode_id(), the division by memorg->pagesize binds
tighter than the left shift due to C operator precedence, so the
expression is evaluated as:

    (128 * 1024) << (shift / pagesize)

The shift amount is at most 7 while pagesize is at least 2048, so the
integer division always yields 0 and pages_per_eraseblock ends up
being 131072 regardless of the actual chip geometry.

nanddev_init() later computes mtd->erasesize as
pagesize * pages_per_eraseblock, overwriting the correct value set in
this function with an astronomic value (e.g. 0x20000000, 512 MiB, for
a chip with 4096-byte pages).  MTD then rejects partitions not
starting on such an eraseblock boundary and forces them read-only,
breaking the rootfs on affected boards.

Add parentheses around the shift expression so that the eraseblock
size is computed before being divided by the page size.

Reported-by: kevinshq <kevinshq@163.com>
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222140
Fixes: 629a442cad5f ("mtd: rawnand: Fill memorg during detection")
Signed-off-by: Shuai Liu <847807867@qq.com>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/mtd/nand/raw/nand_samsung.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_samsung.c b/drivers/mtd/nand/raw/nand_samsung.c
index 0be6b75638058..765c0a7d8b573 100644
--- a/drivers/mtd/nand/raw/nand_samsung.c
+++ b/drivers/mtd/nand/raw/nand_samsung.c
@@ -63,9 +63,9 @@ static void samsung_nand_decode_id(struct nand_chip *chip)
 
 		/* Get blocksize */
 		extid >>= 2;
-		memorg->pages_per_eraseblock = (128 * 1024) <<
-					       (((extid >> 1) & 0x04) |
-						(extid & 0x03)) /
+		memorg->pages_per_eraseblock = ((128 * 1024) <<
+						(((extid >> 1) & 0x04) |
+						 (extid & 0x03))) /
 					       memorg->pagesize;
 		mtd->erasesize = (128 * 1024) <<
 				 (((extid >> 1) & 0x04) | (extid & 0x03));
-- 
2.53.0



