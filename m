Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386756;
	b=uOJm6kpTMEeHT5//mmmQr/kmubcTg3STvfrnqlzC7IHf+0KGKaYJUNPhK9Q/RCVVONmN
	 awKq5VLN2BkYAyRibHWO/aXjY0et3A7QWwyJpdx6r3zYOnVy4iaFjFpQBXXgQBYj4LH7l
	 aYwNOWmKcu/uwseeOP9AnTC0tHHjtZ9UbIh30B3VGr37Y2DmMMzWfLt6s4gdY0wRUzbUV
	 HSBmsR6EQ6Ub8WT1xjNsY2LYMELAFh5eG9mohYkhUwINJvPIfvi7vNE70FJOw2co6Yq/4
	 NgyxmEQGNaDdsro6BCG57SyfyNqVN/rLETkx3iKU70aXfd1+lLQN/ntZBE60VVmAKPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386756;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bm8SVxtyTJ9CZUkHy1YvFPJthGAIoKU1NxF+YYlQzpo=;
	b=UfodYL4XD30IM5keihzA7WY/sT2cRWoDKHrO8bJcqkO8wCzuTXWe4FJ/POR+264x9uXu
	 yvYEt5lHvdel8T92ejsowBz/T66ujKbsAs5Xo60cpCpfCPP57V/0Q/37h4oVuq5nYxnd2
	 NSud/wMiQ2JukyBbXdR8JEdC8l+7VhvR88FxFBAWZbaCdZi8cz18IZTOLt5YeLF/7W5Ns
	 bbxZNjiEWx5K3GgoB0hKsGM2UA+6Td0l1TUQs5zPHyLkoozvPTDtzvDxaKrU5MB++remZ
	 tbW7E2m3mEBEHipmwvP9nBuKGeS8bzQl/8CzyYgde0U38Ujm2SoBg8OulBGesU1au9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MPwftcfY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0E6606A322;
	Fri,  4 Dec 2026 12:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MPwftcfY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59C6A1F00897;
	Fri,  4 Dec 2026 12:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386755;
	bh=bm8SVxtyTJ9CZUkHy1YvFPJthGAIoKU1NxF+YYlQzpo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MPwftcfYfbQQR7MY6qBNyvrzuTbY5OOp0brq+6rpwSyzVWVFG1sYRcEz82dJKY89A
	 31Mo04V5NZEu28q8LzKm4ivKNWh6vY+t8Te1us5by9kf/LwevTfT8oegLBJYQr8pzB
	 10g+Rvztw1W0+5DVzP6j66SR0TcguFBdGigPnU1I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ding Feng <dingf3ng@gmail.com>,
	Damien Le Moal <dlemoal@kernel.org>
Subject: [PATCH 6.6 1099/1167] zonefs: ignore RLIMIT_FSIZE above LLONG_MAX in zonefs_write_check_limits()
Date: Fri,  4 Dec 2026 19:08:46 +0900
Message-ID: <20261204100730.822077899@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Ding Feng <dingf3ng@gmail.com>

commit fb5289b697c965581104bafdd875b969a1db3e79 upstream.

zonefs_write_check_limits() follows generic_write_check_limits() and
has the same problem: it stores rlimit(RLIMIT_FSIZE), an unsigned long,
in a loff_t, so a soft limit between 2^63 and RLIM_INFINITY is negative
and every write fails with -EFBIG and raises SIGXFSZ.

Keep the limit unsigned and apply it only when it is at most LLONG_MAX,
as the generic helper now does.

Fixes: ebfd68cd0c1e ("zonefs: Fix O_APPEND async write handling")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5 Frama-C
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/zonefs/file.c |    9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

--- a/fs/zonefs/file.c
+++ b/fs/zonefs/file.c
@@ -389,15 +389,16 @@ static loff_t zonefs_write_check_limits(
 {
 	struct inode *inode = file_inode(file);
 	struct zonefs_zone *z = zonefs_inode_zone(inode);
-	loff_t limit = rlimit(RLIMIT_FSIZE);
+	u64 limit = rlimit(RLIMIT_FSIZE);
 	loff_t max_size = z->z_capacity;
 
-	if (limit != RLIM_INFINITY) {
-		if (pos >= limit) {
+	/* No file position reaches a limit above LLONG_MAX. */
+	if (limit != RLIM_INFINITY && limit <= LLONG_MAX) {
+		if (pos >= (loff_t)limit) {
 			send_sig(SIGXFSZ, current, 0);
 			return -EFBIG;
 		}
-		count = min(count, limit - pos);
+		count = min(count, (loff_t)limit - pos);
 	}
 
 	if (!(file->f_flags & O_LARGEFILE))


