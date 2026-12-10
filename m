Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911789;
	b=lRdvhtgivyW9StqE3IXNXgK3aLQsTWgsEBJ3+0s2+kvQIehbrHRD8G5hrZkPiyLzujZ4
	 ryF3tCKZJtaZhNNoT4bqAEyYlTsJfALga24LtKoeTct9NcnadwlTsp0oWfIgG8oPwMkUO
	 C1/ilCKGmqRZyKMNfLN8+WrimiVNzraS82g9s31QvULHLGBDkLakINHpqXGBZPIYu6ZUE
	 fdYUs0G+R6ZuyL2HUJEFncoJJG+7FxBQzF8ErPFByd9y1AaE2AoR0tLPqBcg4EAbtBABK
	 pmYUduzS9NYrY6l3UKO81lBSOtugIkzQPWszGqoT9WG/JgDWShkSos+/JvunJOl68/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911789;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fyTZ7G/WzYjZ0H0wtKjltwfRXV4ON07pXdNLV8DojLE=;
	b=CbAbpeTR1SyrdmdXbISejd9sK0LBiU6lWPl2J9yg2YRNEI6NTv68uZh9IS5F5U9Cm2/s
	 g5fxaejA7T6b6YkpKLSvDeWmgSfJXfQgQc0Kl1ElKLDIm3SkUOuN2S+dBu66RwNxGdGoT
	 kOSfOE62KxzOOJlBOw40UL2m2Zmkx6xYd8VExvZliYXgD07YNvwUDSUR4uafpt444EYPo
	 DqeDUTOf4SWU+NP1r5kk6REVgTaimTcmmHOG0qs8NvGKZwiwwkSmRbOngOw/j79YUC4Mg
	 ZUKaaiN9R9mqLz99uzmBqxk7p4vI/87Bhgj9X7jXnSFx+fU3obDyc4gymzAvdpN+abg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WVy5geU6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C0E606A31D;
	Thu, 10 Dec 2026 14:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WVy5geU6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 190FD1F0092B;
	Thu, 10 Dec 2026 14:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911788;
	bh=fyTZ7G/WzYjZ0H0wtKjltwfRXV4ON07pXdNLV8DojLE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WVy5geU6V9enSYWMLlBr77JWAEO/CxjabwWctwRE9/IqRh9l5UFR9/FWarDwIpAAE
	 wtBYhH9sU93uCqB03opYHEpOgJ6MwILWmgHfnwfjiV1XmRwAJYtUCqVbbWN7Wa2A8l
	 vtQGqC/VM2tpXRaBItxGnS+XOobk2OmgL6fsYctA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.18 083/588] nvmet: read CRTO from the capability register
Date: Thu, 10 Dec 2026 14:32:35 +0100
Message-ID: <20261210134034.220157204@linuxfoundation.org>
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

commit 103d47f2e192d86e97f837ffeb9f6c94d68fcaa0 upstream.

The CRTO property reports the controller ready timeout, which lives in
the CAP register. nvmet_execute_prop_get() extracts it from CSTS
instead, where only the low bits are defined, so the property always
reads zero. Any host or tool that reads CRTO directly then gets 0
rather than the advertised CAP.TO.

Read NVME_CAP_TIMEOUT() from ctrl->cap.

Fixes: 1e058089d28f5 ("nvmet: implement crto property")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/fabrics-cmd.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/nvme/target/fabrics-cmd.c
+++ b/drivers/nvme/target/fabrics-cmd.c
@@ -69,7 +69,7 @@ static void nvmet_execute_prop_get(struc
 			val = ctrl->csts;
 			break;
 		case NVME_REG_CRTO:
-			val = NVME_CAP_TIMEOUT(ctrl->csts);
+			val = NVME_CAP_TIMEOUT(ctrl->cap);
 			break;
 		default:
 			status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;


