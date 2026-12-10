Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916563;
	b=LbVyQx2qrMsS8qX6IPV2X0DZg0I23Jj8yuj5mmD/SsmSloIc1JukEosmKJ92EetWElTy
	 iGT8/EqQn7qS9KGmdL+IzIhcZay5cLnNDoHxVAzGALmwIWPLowme5vkYXUm7G7UluQCWL
	 GIE6lX7GCifW4K1dgLGUgzwBcH4oKnJUBrUAE9zxa6l1gEFyua9LxdtG5SD+HsBePi1AO
	 IFJLhFt3hT6xT6KHt1cwaRNMqhdHm0M4U4S4/U7kE3lihn/7EUwWzyDQw75LOW8SBf0mR
	 n9o+x7Md1M1kyBs/qMi0EW8NM2zDwcu103BoywjqtTGgCiTXULDWU+iAwSpV0K4lZVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916563;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Y3/XsCPfVhjMZAh7rd1wni0ZasTLIlqZLX1YmO29L5M=;
	b=q4gItgPo2rCCDRYxznyaN15k5F96vfm/ez87gWoEUHkCfyF2Bp0w1/xVwZbu/a6rN50e
	 iE7wN9ZNAIVsxZrbFObxXO+BPuMhYyxP83krKiJLdP2LKkIoNZBUPsKAQ0O/ZHQx7aSqZ
	 HASxqUo8NS1uBUB1AOWoInrFP2W0sgXbI6IxKh9IgkhhUsRtK/lLtpxP4yLeHWyVdr2pe
	 4yQEYybeN+wPhgdu1Mi8oofRDnWGma62DoFAP4/7aOeV6AN6l9w6K3Kmg4B6/0VOm0JXR
	 5erl2ZJAYJPAbH3KwpfQVsV8QkGedUxzgVpus4mXo3Jhz6w6wKfXrrYJB98Ylxlhh6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J3K0DQVu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B31606A325;
	Thu, 10 Dec 2026 15:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J3K0DQVu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED4981F00936;
	Thu, 10 Dec 2026 15:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916563;
	bh=Y3/XsCPfVhjMZAh7rd1wni0ZasTLIlqZLX1YmO29L5M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J3K0DQVuJzYFd/RWCW4IsVWdf5y0NakZS7MpCxDGz2IblfAWnBXGxOjwZdx4qlc3E
	 iaaOAH/u1oJjFX6JethNaVjU5YUhlpD+1mzOXtJyI34IgfUCj8+ozD57vw8GxUt+wX
	 +rvrG99jWmVtisuKxB1g7q+QTH6jYiEjnR6baTqU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Jiri Kosina <jkosina@suse.com>,
	Ibrahim Zain <zeroxjacks@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 420/502] HID: logitech-hidpp: Check bounds when deleting force-feedback effects
Date: Thu, 10 Dec 2026 14:39:28 +0100
Message-ID: <20261210134034.310755424@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Günther Noack <gnoack@google.com>

commit e606d8329be1e19b7eb3e0c6c72a73cbbb25ae3d upstream.

Without this bounds check, this might otherwise overwrite index -1.

Triggering this condition requires action both from the USB device and from
userspace, which reduces the scenarios in which it can be exploited.

Cc: Lee Jones <lee@kernel.org>
Signed-off-by: Günther Noack <gnoack@google.com>
Reviewed-by: Lee Jones <lee@kernel.org>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hid/hid-logitech-hidpp.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index eb3066cd24d47..4344b68fce6ec 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -2530,12 +2530,15 @@ static void hidpp_ff_work_handler(struct work_struct *w)
 		}
 		break;
 	case HIDPP_FF_DESTROY_EFFECT:
-		if (wd->effect_id >= 0)
-			/* regular effect destroyed */
-			data->effect_ids[wd->params[0]-1] = -1;
-		else if (wd->effect_id >= HIDPP_FF_EFFECTID_AUTOCENTER)
-			/* autocenter spring destoyed */
-			data->slot_autocenter = 0;
+		slot = wd->params[0];
+		if (slot > 0 && slot <= data->num_effects) {
+			if (wd->effect_id >= 0)
+				/* regular effect destroyed */
+				data->effect_ids[slot-1] = -1;
+			else if (wd->effect_id >= HIDPP_FF_EFFECTID_AUTOCENTER)
+				/* autocenter spring destoyed */
+				data->slot_autocenter = 0;
+		}
 		break;
 	case HIDPP_FF_SET_GLOBAL_GAINS:
 		data->gain = (wd->params[0] << 8) + wd->params[1];
-- 
2.53.0



