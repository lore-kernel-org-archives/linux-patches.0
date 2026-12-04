Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389477;
	b=zs//kb4qlEsFV+82yNYcxrbcrbvCjz+dd19h6CrNzx0G2FEFGxpMNzrq+6In+QonamNq
	 e58WAgyXh/YhdMlS3H2bDatriqncdsNMYDXskeEbnHBN31qw10rLAieuBp2DO2VxXItoI
	 bGX1sEC6riQY/fWtU3HOu7+ajAZCd/BzcTKqsiAC5Jr08vpTDFJPtq+lZRxCk9a5K3oqf
	 HQuZlnzhGaRk4V1WzCZdwzenxB2MqQNCV2719/NIRb7zVCqbtAJMEh2Uwt44QfnR7EA2W
	 WpvkPXDBKTz6Ym+wpClKVUUY33XOlYfyCWJzfn8zPAcyX/EzhmZKqSQmoX8KOPjzLJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389477;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/yed2MrRfZZErKy9TCyDaveofCynE25gpNQ0KmxqEPY=;
	b=NhY2Z01e9gD5gXaD48uNsdaKmfaryQwqD9DI621sbgbXavZimuLhnHF+XkC6+SMYszy8
	 GVoYcfsJfF0T3yedIel0W6cNIG9T8o9vWHlZKztAa+SZoEfxFsfpmJ5Yuv1h28PlG3ayH
	 xfAiXewdGykhYPKz7k9aWTsF4QArDiE+rsyzukYzeEVkyjrB8ThJFSxUO4mqzpStwO7Sl
	 utsDIWTKN+8aXsM3Aoptu1SWZEPsP5gy5PXaYDOtNewp9gSvWPD5QCazTIGuhzYVRQLoS
	 2xF2u9v1Piv8/UJ4rwtFwKFbo0X6azF5F722KQRMkKKLaD+WekBPo/WBy3wYMTDQaGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LAMKWtBg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F333E606A322;
	Fri,  4 Dec 2026 13:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LAMKWtBg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFEF11F000C2;
	Fri,  4 Dec 2026 13:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389476;
	bh=/yed2MrRfZZErKy9TCyDaveofCynE25gpNQ0KmxqEPY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LAMKWtBgBZHDbbAf7Gv2HS+BaVEWo5n9Ax2ySXdTJw2zecFlfZK2h+R4EtmxxiALF
	 AcNEDpcxlPE2NxxE7rxTQ8dd6B8EykH8eyoT9PX5oIAwsxjX4LFIPiHvKjqSrjoytv
	 bDPGHPO/riK1Nt6Bw4vAvAfj2MMabyVeUd9ZdJIA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Hannes Reinecke <hare@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.1 1005/1059] nvme-auth: use the parsed offset for the DH-CHAP key
Date: Fri,  4 Dec 2026 19:08:56 +0900
Message-ID: <20261204100710.019665985@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit f7141618d5d0b51bc2a64961bab738a0fe57e83f upstream.

nvme_auth_parse_key() accepts the DH-HMAC-CHAP key with

	if (sscanf(secret, "DHHC-1:%hhd:%*s:", &key_hash) != 1)
		return -EINVAL;

and then skips a hardcoded ten characters:

	key = nvme_auth_extract_key(secret + 10, key_hash);

The ten characters assume that the hash identifier is exactly two
characters long.  A string such as "DHHC-1:1:" still makes sscanf()
return 1, and secret + 10 then points one byte past the NUL terminator
of the buffer.  nvme_auth_extract_key() starts with
strlen(secret), so it reads past the end of the allocation.  The sysfs
dhchap_secret and dhchap_ctrl_secret stores only require seven
characters and a "DHHC-1:" prefix, so a short value reaches this code
(even though the nvme-fabrics option parser rejects secrets shorter than
eleven characters).

Use the %n conversion to obtain the real offset after the
"DHHC-1:<hash>:" prefix and reject a string where the prefix is not
complete.  This accepts both one and two character hash identifiers and
never starts the key past the terminator.

Fixes: f50fff73d620 ("nvme: implement In-Band authentication")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/common/auth.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/drivers/nvme/common/auth.c
+++ b/drivers/nvme/common/auth.c
@@ -459,17 +459,19 @@ int nvme_auth_generate_key(u8 *secret, s
 {
 	struct nvme_dhchap_key *key;
 	u8 key_hash;
+	int offset = 0;
 
 	if (!secret) {
 		*ret_key = NULL;
 		return 0;
 	}
 
-	if (sscanf(secret, "DHHC-1:%hhd:%*s:", &key_hash) != 1)
+	if (sscanf(secret, "DHHC-1:%hhd:%n", &key_hash, &offset) != 1 ||
+	    !offset)
 		return -EINVAL;
 
 	/* Pass in the secret without the 'DHHC-1:XX:' prefix */
-	key = nvme_auth_extract_key(secret + 10, key_hash);
+	key = nvme_auth_extract_key(secret + offset, key_hash);
 	if (IS_ERR(key)) {
 		*ret_key = NULL;
 		return PTR_ERR(key);


