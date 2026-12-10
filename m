Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917007;
	b=ovkc1Z792ji/7Y9BFRSStqrc07xmAyZq3GdPIYdw5cfapB6TUkXMukUe84aRsVsXR/sR
	 ebMsy34DNEPrsWCpwmEUq2f6+3FVWgKv8+18QbwLfRMHVrI1lJVpUT/snbWeDLPRMI46v
	 nxVUb3EYP+S3hYw3qh5/dk+v10dmweExmG47NBfs76RyaJZ73zQh8PsSvz2aVqaFkoQdZ
	 Lv0q52gTOFXNa+pj5EgoesMzfHmYe/UaEoTaFRob4I0sKgYgNcNvhuwGYfpxaNLkSbdxO
	 3xzbUopU9RaGcuquM6oIXoZqALOCcyNGC93AlipAopl0IdEDB+QQJI1ZebWWaoanX9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917007;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bvu5dpAnR9GVVxo9mnXyQ+TFbx3Hv1pcK8R2hVGQOqc=;
	b=xp0u59dH6TrPiYfzfWZXVemWs0bQ+QZg2BBG7n41svkkf/OoMyo4NsmnS0ZM94XiDU8M
	 rYt/JNwC3zPnmIfgD7uDIMGH87FzxQs7viT1mz2DiocdNvqxNYhNK2ySezCFR2aPBvLUM
	 Hb838xAoINCAtQ5VpfMw/JKYcfJIPBr94iTUA2mtjtW0wwZeWrRs83YowFlXx0Thradok
	 db1YmHq6WjPOeKThfGhVygpz+PaiE73wBacT+RCDoyUmripqs30ME3/AT2XiRvL2NQ+UU
	 NNHAWeBeV90YZd+52G5OAvCPzjeMmiW9/jTrNC0zh9VRPRheA53a8BFwE61rTrq33Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vk8ylsvG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D44606A325;
	Thu, 10 Dec 2026 15:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vk8ylsvG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1382C1F0092B;
	Thu, 10 Dec 2026 15:36:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917007;
	bh=Bvu5dpAnR9GVVxo9mnXyQ+TFbx3Hv1pcK8R2hVGQOqc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vk8ylsvGTCOpmemZCblYe4Ll/hS7S1xgIUoCZTyF5XR5yNjQZGHOfRwsipJfnJ81z
	 ziZbd/BA6xeLPmtqHCcJqsjMWqbIV/2FW/0BnAHJuP2wHwsKQcuIxkqqUyzRYY5UTL
	 CnQ96Ep3C+SkkJH9m6ecDSnWGgGAePzGwkADuSOY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ruoyu Wang <ruoyuw560@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 078/443] ntfs3: initialize err in attr_wof_frame_info
Date: Thu, 10 Dec 2026 14:34:41 +0100
Message-ID: <20261210134022.047687484@linuxfoundation.org>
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

From: Ruoyu Wang <ruoyuw560@gmail.com>

[ Upstream commit dd64afb32c4d8d3c934ae84df59a2e463d6fa43c ]

attr_wof_frame_info() may reuse a cached offsets folio. In that case the
loop can fill the output offsets without calling attr_load_runs_range()
or ntfs_read_run(), leaving err uninitialized before the common return
path. Initialize err to 0 for the successful cached path.

Signed-off-by: Ruoyu Wang <ruoyuw560@gmail.com>
Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ntfs3/attrib.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
index 5f630206cf94a..507abc9034ac8 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -1394,7 +1394,7 @@ int attr_wof_frame_info(struct ntfs_inode *ni, struct ATTRIB *attr,
 	u8 bytes_per_off;
 	char *addr;
 	struct folio *folio;
-	int i, err;
+	int i, err = 0;
 	__le32 *off32;
 	__le64 *off64;
 
-- 
2.53.0



