Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380411;
	b=hqYppt6WnxlfQWkIZETjT3d4e6YXI14ILrkdKGO3cv423e2jZfJn39t5uu++jFOYWTZg
	 82JhvKQsGduu2J2gg4wh/VXmmtDfkYHf0ucuJ2pzE9KzM2dxE1XN+80AhAkIpW16en60C
	 6PW/CK3SSUGDZ5o1j8X7s+2Ec6txdI1d6A6dgKsCltyUPfz8IZd2H4MY3wdmGAWLR3oGW
	 YbR02dh0722bf1Qn5H4AQKjOh0D8zL3/D4CufTH9rLVTkIQQAwbTl6qSy6HaxFDSOdQzQ
	 hbqJLqVWIBDe5zjxNvPM25ssQbB6nwG2SI5g+NvtGINHmI2awM1vwC9TctsbtXR3APg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380411;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M3WLoYi2lMGFciGBjofG7RrVZuOsT1pBm4sLHB2+m64=;
	b=qukE8QQQWg2490yBT/MyMxF1jF6nPQl/VLwQn1oGRfu9XlSeyq+zH3UOfGDZY6e0kUl0
	 gyUAdgUKcWuHr3dKOu7ZnbhoEenMzGBbx9wvp0k3LFTc1rU3WvxlNitfpdky47Ojhjvqi
	 icz8DEqxBYJZ1vVC8ud0jEsenTsVrOr1e7b1qh7lJo93N8ONQAPZ4kBcSUjkkt0I2VSUj
	 sWV4O7L0c7+iOApFCF1ApdPlWlXsvCeltAafuc53aY4CtRFZmp3CX5Ol+TvQGp+RTMncm
	 IPMIv35MEyHi1r1PYAEWeADbt3nswAn7Ie8XxOTU48jDySFFODsHjsm8lR1cRZ+bOUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2wEdARY+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD5B606A339;
	Fri,  4 Dec 2026 10:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2wEdARY+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6727B1F00931;
	Fri,  4 Dec 2026 10:33:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380410;
	bh=M3WLoYi2lMGFciGBjofG7RrVZuOsT1pBm4sLHB2+m64=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2wEdARY+/kuaRyzK3lh2mvqmLJpBdMRG/+rdXTNpdtvz8lipd1qClMFMr1blibYAO
	 Z9wEqXtPsh5B2zykdVcjiGVXLu5XlurjsQl1Kus929o/Ovoa0rZvHUfZbMCZBlPrZ9
	 GF04vKioxxJ0DVtHg8xKIKYZDbIKi0mJfGDGTcW0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 224/742] btrfs: fix incorrect task accounting on error during io_uring read
Date: Fri,  4 Dec 2026 19:01:28 +0900
Message-ID: <20261204100641.023422722@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit 42de7db475fe895d97934b73a06527a2e4912d93 ]

We are passing 'ret' to add_rchar() under the 'out' label, which is meant
to take a byte count for accounting, however if we got an error we pass
it to add_rchar() too, which is just wrong. Fix thing by passing 'ret'
only when it's not an error.

Fixes: 34310c442e17 ("btrfs: add io_uring command for encoded reads (ENCODED_READ ioctl)")
Link: https://sashiko.dev/#/bug/linux-beb0369e-eb47-41d3-86c1-e79cdc2de157
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/ioctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 2ea0146730d88..5245ee0413791 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -4661,7 +4661,8 @@ static void btrfs_uring_read_finished(struct io_tw_req tw_req, io_tw_token_t tw)
 	btrfs_inode_unlock(inode, BTRFS_ILOCK_SHARED);
 
 	io_uring_cmd_done(cmd, ret, IO_URING_CMD_TASK_WORK_ISSUE_FLAGS);
-	add_rchar(current, ret);
+	if (ret > 0)
+		add_rchar(current, ret);
 
 	for (index = 0; index < priv->nr_pages; index++)
 		__free_page(priv->pages[index]);
-- 
2.53.0



