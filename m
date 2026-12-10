Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912072;
	b=PT+P/MMxMPOruxi+uJ8qGUkuDMSjHktNOZ4uIZ9zN6OTDnHAncLYThEshkTQMKzDZ4qx
	 CaKBEaBFUnd7tjZ35I1U6oyiE5dNkaJzy//aJPj8l7CobhDTdx/Zycv81vDZsY3BAwJyy
	 nVDEA8Os5o4rcjSCAD15R74oAUCOzfHLsLW+EQHiaCrUvp1Uw6MZj7Es9cXcXyotQ27sj
	 7Yve6RlLnpr/UQwfRRIOG7Etut/mfjNfIdMWYNKrI6v0WPuQ9w3HMxwY3buvgmJQWQu/k
	 fvEDIW2Ko1XxdmmEqT2XLyXzhuGD8ZqmtxehIrsI66Zo3XVOegx9jh3vniv20/Lybwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912072;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vWjzbx2m1S3eK6YK1jUfI+gpnH+ZFpcBedr8+2TEq1E=;
	b=bGjNosI1BUKqsms3ahGJPKGdQHDmZ1HR4szeg/SC8g4hVxEHuLhd160gyHEuqdMfIfpe
	 lKnMBLh2yURB9CLibJVr/j9a03RHdSpLzqY1luk0A44yJ688VK5HrS/R9hhWE6ELpzUKp
	 Y4go20S2J3qTrt4VNt0FeU84S5yRg/8scbcQyNtQzcF9oIP/JZJMKHXA0UEh2TT19jVFb
	 tTl4JiZhTVksofYuBpxuTWGamXKyiNXUWLYZpqa/ycp9Em3192bmMk43a+fs0+zbj4LEu
	 DSC9NMCa4O31k4o+BTH8J0bIKRFmJGwSmDz1YJFhsc3r0K62mILSxLR2jkYIQOfCU1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q7StMote;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201FC606A31D;
	Thu, 10 Dec 2026 14:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q7StMote
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 728A71F0092B;
	Thu, 10 Dec 2026 14:14:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912072;
	bh=vWjzbx2m1S3eK6YK1jUfI+gpnH+ZFpcBedr8+2TEq1E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q7StMoteWR5GUzo1CQnUHge2jUo/8Grq4HCpzmrHSx/l1mMfMkkSp4Ty5nkuzTjy2
	 /oNCs+aIjLSN7Px1m6TZ3odHDxqvwEgx9Ut/PsFK+a6gOXEyfR8Kd51ZBQR+vA4x2/
	 pxqrH7qSaWbV2IyKyv5QPS70mmH4Bs4HYizVtATM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gu Bin <gubin@cmss.chinamobile.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 145/588] tools/virtio/virtio_test: advance next_reset by reset_n, not completed
Date: Thu, 10 Dec 2026 14:33:37 +0100
Message-ID: <20261210134035.819601696@linuxfoundation.org>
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

From: Gu Bin <gubin@cmss.chinamobile.com>

[ Upstream commit 8f5c79a95d007c7577201e1b6066f58770fe8f9a ]

run_test() arms the next device reset with

	while (completed > next_reset)
		next_reset += completed;

next_reset starts at reset_n, but each rearm advances the threshold by
the absolute completion count instead of the configured interval, so
the reset cadence stretches after every reset: with reset_n == 16 the
resets fire at completions 17, 34, 68, 136, ... instead of every 16
completions, and only a handful of resets happen over the whole run.

Advance next_reset by reset_n so resets stay evenly spaced, matching
the --reset=<n> option meaning.

Fixes: 264ee5aa81ec ("tools/virtio: Add --reset")
Signed-off-by: Gu Bin <gubin@cmss.chinamobile.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261105074741.2177-1-gubin@cmss.chinamobile.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/virtio/virtio_test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/virtio/virtio_test.c b/tools/virtio/virtio_test.c
index 028f54e6854a8..b8deca893f122 100644
--- a/tools/virtio/virtio_test.c
+++ b/tools/virtio/virtio_test.c
@@ -250,7 +250,7 @@ static void run_test(struct vdev_info *dev, struct vq_info *vq,
 
 				started = completed;
 				while (completed > next_reset)
-					next_reset += completed;
+					next_reset += reset_n;
 			}
 		} while (r == 0);
 		if (completed == completed_before && started == started_before)
-- 
2.53.0



