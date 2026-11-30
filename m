Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051314;
	b=oykjvTCJcmplpG2YWbzfuTtVPmNK5IBRorwNgvYcW5cs+K52ZTWR9nUqC0nZkyiZW96H
	 0Cz4mvMCag7mX70WnVIZ7yfXky1thzFQJdhm174J6XdnpdbPR5rqj7bcqgiSa2V/vz5kF
	 Wjp5p7SirxGjnIdaXdqEhkMW7ODTGDZ29z03GytaZRN67m4D4dlfXkhvUkZSYhweucIJx
	 gxxaZ0uD3Qzzo6YBk6LrUBO1qlu6mz34L/pIL7xK7EcUvTG5CPXVjQfb970+WWtSKJMri
	 tC0/a+Qh3xXQC/fOGG8Fx48wRh/iPxU+nfCFSWHOxDIusfRQmlPLi+YmzdpRYTR7ROA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=voKNeGCfjQ/RUEKB088mfJSbQUo0HXAkc1H/W5IHZDA=;
	b=JD0vjTrYUzY4bACRmWPY2uOzNwaUdji8xb5XzInHhF6BvvErVL47ADwpgKFkVlOQu9hc
	 +U2yMeHshT1/j0aUnkgVXpbnZmRsBMmP6/YRoRIdqZP/2Grho/RferTKUELATJbnD4dI2
	 tMRj7gvucw4y6KhWAWvJOu7hUOtTqX13umvIluYumNIIPr0fBbwqqF2t8nq+k2CYl4O1q
	 ge3Pj/dFrpDCQdpItGW4KJNW9l0qddHTfcUDLNIZU9CWpNTb5qTV/fdtPv5Ig1Nw1HQgF
	 kHEXZ6+g13X9rK3qqX3+XnQYkXNGonUCFr3tXcWZGb5UvP3AzuSKdVEnEXkQr9YsF8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1QrrnL2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="g3aax/h2";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DFF606A329
	for <patches@lists.linux.dev>; Mon, 30 Nov 2026 15:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56DFF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1QrrnL2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g3aax/h2
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8D5l2857716
	for <patches@lists.linux.dev>; Mon, 30 Nov 2026 15:08:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	voKNeGCfjQ/RUEKB088mfJSbQUo0HXAkc1H/W5IHZDA=; b=U1QrrnL2mC1nbKyH
	jHj7f4oZaT9G7pVMQlVHiZyCgQrxO1JSb3Cjn3zMKFp2jeFWjW5glTvIush76LyA
	zfjTKNWjW8N4nH9EBVOKnhiWe/lBD9V1EtUCQ2l+Gy+9UeNkffLBviWAmJxYTPxF
	+YZDPXk3XBb0YD1nfvtG3F6tYXd6CSOz36mqYtiFGn0U89HWk0Gcczi6R3RCSmth
	xVXCoGEB4+QKuPekgkdqL/VJ3vjm3Fc+92Z2JYS/scBPu/hEy7ih3l/bOX6y2CnA
	+v3ghbx93INGGKdfym0zleRyOazPy+u1O36odttnxjap10rFsOhdWcqr+nUqgAzl
	d7b7og==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0sdax-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <patches@lists.linux.dev>; Mon, 30 Nov 2026 15:08:33 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so10163356eec.0
        for <patches@lists.linux.dev>; Mon, 30 Nov 2026 07:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796051312; x=1796656112; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=voKNeGCfjQ/RUEKB088mfJSbQUo0HXAkc1H/W5IHZDA=;
        b=g3aax/h2gZ+1qVUTsQJC2vmyX03Sg9/5/MXuneJ9XydRa/BZUS8GNwvYx+77nue4yz
         IKLbXL8JmyniPJyaa0zNVhCDQfXidDXqXrh0F0xHUzzVYAUArTso8cEXJodyKiv2O00S
         FrWTLLQiGtf4f/8SqQ9CHpBJSEa1kx85HG+ZzEeBjQlQc2I/c1YeOatVSh1Pu18Yfhqb
         v5Qc95pMkSH7IAXbghuEJlGf+UiUKy9xeruI/FgW5h6BsfCQjP/PquDsHHMOhTFtRsO2
         6LWbEoUnh2SKiK5JerSp09o5dis8e5i6Lix4W/ZuM6C++wP6yAlYpVkykIRroRcia4gA
         Lfpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051312; x=1796656112;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=voKNeGCfjQ/RUEKB088mfJSbQUo0HXAkc1H/W5IHZDA=;
        b=gVZdMuf5HAhuwOOF8pBrExHKSA8zm+14Rzl9NtTVQOl03haG4IXLxMXjqXfhSIvMY7
         uhYZ2o9yhcfVsng0RZSLEeTVq4ihthuHehfzHwcj+NTT5NzsGOQl6lloBhlBYfyF6ocK
         onjKUubjZn6rgRIumtfPDRJfRCjmLXbUOc1xg+SfM9EJBSj4W+752L0EgxtmJ1Us6w1K
         W3ptku1jlGL2dSNoUQ70qXNT3Chm0GJXZuGOpaF6uCdTKuHwqjfU6ZAitJ2Z7B+hOHTQ
         u44fnzCSoQEQSd8+zLIJFK5rB239nOGoRyyruy4IRS/5MlWfPSKKbTguu1NRD3HorTju
         fI9g==
X-Gm-Message-State: APuU4Z+7NLpI+Fmv36pJPahhUMuNMnUz/xgykCZw+u2WmRBVgX1r+Fn9
	IiNIb99H6XbDuRSy7cB4n0RdJ1r6TTu5WurcmkFetoOtLgYPG8dFUMv0f0FeGhVSbYLFfDeahte
	vzYQf1fe8FlQSiGVzNIiEcpw+yv4TFEqK4nw0Y1+4d0lROQYgCEGBJ9hyzzBn
X-Gm-Gg: AZFdTZfjBkguNqq3D08Jgww225BKZrQA2cKoMlfcqAJDDVF0N5bR3UP05YM1T+QmQhn
	vIo1ndyWae5EoIl9NNnR1t+LTae6zEcG6v7ldg9pTEBw1JYCirZg7xkFMIJxIU8PgNfzBOlrvB5
	k49RIczkwz8gtSLlauJNEN/w+AyKIcUKPaI2gS3W5vB70tAL0UF8ou7imOzmKbc92OLdavLE24+
	WASNxoIbWL6bIRKaIxFUXr5xblU0n4D9zJLrMUaWwBeb8avaAX5SdQLAAm5f9U1Z+hbeMSgs4Fy
	sWtWO08ff9buuyPbI059ZhX/QNL0H3u2eFsKCWl1vPClWHuLFN93qVKAvUgCtJvT5Y3lqVRoVE4
	VvTcDv0wSmjWRQJcN366xLpzXRkowJgzFfnyN/4cVCZzQafEUw/Kn7iac/dG9CpjOTSO6gUAHnV
	g4BD7hwbKIh5DLsnlkpAM9kEaewIXpD6vpmg==
X-Received: by 2002:a05:7300:d40e:b0:386:bc40:1508 with SMTP id 5a478bee46e88-386cfc4cb54mr16457283eec.14.1796051311948;
        Mon, 30 Nov 2026 07:08:31 -0800 (PST)
X-Received: by 2002:a05:7300:d40e:b0:386:bc40:1508 with SMTP id 5a478bee46e88-386cfc4cb54mr16457169eec.14.1796051309507;
        Mon, 30 Nov 2026 07:08:29 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm95410848eec.16.2026.11.30.07.08.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:08:28 -0800 (PST)
Message-ID: <c1dde98c-9573-4826-81a0-353115a3aae6@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 07:08:28 -0800
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 7.3 0061/1005] wifi: ath10k: Stop unanswered temperature
 reads
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, Filippo Falezza <effeffe99@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sasha Levin <sashal@kernel.org>
References: <20261125143821.729802100@linuxfoundation.org>
 <20261125143823.169938067@linuxfoundation.org>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261125143823.169938067@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: o4zZqCYlRzEjkD5ORe6u8j9HbqrYvwrG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfXz67tHD/taFHb
 6fCdAXdJNxSSi+SbvADYaGcJm3YRWoO4qL13QmRDVIW22NuM6s8Ch2C0eZ1DLnJLXCSksOZ0G6T
 F01fC5WxN+GAbDoIQxnSLTcOCyr2Tjg=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d9171 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=AFs2okUD_9vnxiqJAYcA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfXxA8Ye635t4jJ
 pQBhWHBKFiRqgrvB9nSmgTLvk3aUkOVbRU9rSDWDIxrIGvrYpabGvAwdAqUU7LG/HzDOOLpJ4CU
 WBe4aOStvgB23zGnNVn3rV2LdiuY/ymYS5JHSKPQxNe9gXTcRcysInnFKS5GvX+/WnIVWOmfdiQ
 QgZk/nQGndmUnbFvfntzz7etUryQ/dpRwOpGObe1dIJx0uDaR3f5+evxZqhvz/HtVST4psq0C5M
 bE/B8Z9qQysZX9xukj8mBZfA5miAibtakHLUdCbHmeKqEf7lOHi1Ylmpnz6uJeVozzn3PFC2ITI
 5+5Jz98q6i/izwvsdeQ69HbTjhbQ4dSnlIATVmWeP8NSGPqSb6roXy39Hqj+f77nrlZtQNd+mG0
 5nJZiYqZ8vtuwUzk7QaW7Cbc25MMpId0mv+trj8tJTvv4D7apVMeRjSaI5pcXa7E5Sc0PJhLpVE
 QpAcfQEFzyCrx8cVWDQ==
X-Proofpoint-ORIG-GUID: o4zZqCYlRzEjkD5ORe6u8j9HbqrYvwrG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300060

On 11/25/2026 6:23 AM, Greg Kroah-Hartman wrote:
> 7.3-stable review patch.  If anyone has any objections, please let me know.

this was reverted in Linus' tree, please do not backport

